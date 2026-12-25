(function () {
  "use strict";
  var $ = function (id) { return document.getElementById(id); };
  var mode = "video";
  var audioFormat = "mp3";
  var bitrate = "192";
  var playlist = false;
  var pickedFormat = "";
  var quality = "0";
  var busy = false;
  var lastDone = null;
  var liveJobs = {};         // jobId -> { title, pct, state }

  /* ---------------- helpers ---------------- */
  /* Sizes are decimal, the way Android, storage makers and the release page count them.
     These used to divide by 1024 and still print MB, so the same 100,496,987-byte APK read
     95.8 MB here and 100 MB anywhere he was told about it. One file, one number.
     One format too: there used to be a second, tighter printer that dropped the space and
     rounded to whole MB, so the library header read "175MB" above rows reading "120.4 MB".
     Every size on every screen now comes from sizeText. */
  var SIZE_STEP = 1000;

  function sizeText(bytes) {
    if (!bytes) return "0";
    var u = ["B", "KB", "MB", "GB"];
    var i = 0, n = bytes;
    while (n >= SIZE_STEP && i < u.length - 1) { n = n / SIZE_STEP; i++; }
    var out = i === 0 ? String(n) : n.toFixed(1).replace(/\.0$/, "");
    return out + " " + u[i];
  }

  function logLine(text) {
    var el = $("log");
    var lines = el.textContent ? el.textContent.split("\n") : [];
    // every line carries its own time, so a stale line cannot be mistaken for a fresh one
    var t = new Date();
    var stamp = ("0" + t.getHours()).slice(-2) + ":" + ("0" + t.getMinutes()).slice(-2) + ":" + ("0" + t.getSeconds()).slice(-2);
    lines.push(stamp + " " + text);
    if (lines.length > 400) lines = lines.slice(lines.length - 400);
    el.textContent = lines.join("\n");
    el.scrollTop = el.scrollHeight;
  }

  function setBusy(v) {
    busy = v;
    $("go").disabled = v;
    $("progCard").classList.toggle("busy", v);
  }

  var lastErrRaw = "";

  function showError(msg, raw) {
    lastErrRaw = raw || "";
    $("errMsg").textContent = msg;
    // When the answer is a sign-in, that is the action: it takes the primary weight and Try
    // again steps back. Two big yellow buttons on one card compete for the same tap.
    var wantsSignIn = /sign[- ]?in/i.test(msg || "");
    if ($("errSignIn")) {
      $("errSignIn").classList.toggle("hidden", !wantsSignIn);
      $("errSignIn").classList.toggle("primary", wantsSignIn);
      $("errSignIn").classList.toggle("ghost", !wantsSignIn);
    }
    if ($("errRetry")) {
      $("errRetry").classList.toggle("primary", !wantsSignIn);
      $("errRetry").classList.toggle("ghost", wantsSignIn);
    }
    $("errCard").classList.remove("hidden");
    mood("err");
  }

  function clearError() {
    $("errCard").classList.add("hidden");
  }

  var engTimer = null, engPct = 0, engRunning = false, engResumed = false;

  function engAgo(ms) {
    if (!ms) return "not checked yet";
    var d = Date.now() - ms;
    if (d < 60000) return "checked just now";
    var m = Math.floor(d / 60000);
    if (m < 60) return "checked " + m + " min ago";
    var h = Math.floor(m / 60);
    if (h < 24) return "checked " + h + " h ago";
    return "checked " + Math.floor(h / 24) + " d ago";
  }

  function engineInfo() {
    try {
      var s = JSON.parse(AK.status());
      // the engine version lives in the APP tab now; the footer carries the credit and the trust line
      if ($("engVer")) $("engVer").textContent = s.version || "-";
      if (!engRunning && $("engState")) $("engState").textContent = engAgo(s.engineChecked);
      // an engine update that started before this screen opened keeps showing
      if (s.updating && !engRunning) {
        engResumed = true;
        engStart();
        $("engUpdate").disabled = true;
      } else if (!s.updating && engResumed) {
        engResumed = false;
        engStop("Engine updated: " + (s.version || "?"), true);
      }
      paintAbout();
      return s;
    } catch (e) {
      return null;
    }
  }

  // The bar fills in hard 8-bit jumps, never smoothly.
  function engStart() {
    if (engRunning) return;
    engRunning = true;
    engPct = 0;
    $("engBar").classList.remove("hidden");
    $("engFill").style.width = "8%";
    $("engUpdate").disabled = true;
    $("engUpdate").textContent = "UPDATING";
    $("engState").textContent = "Asking for the newest engine\u2026";
    engTimer = setInterval(function () {
      engPct = Math.min(88, engPct + 8);
      $("engFill").style.width = engPct + "%";
    }, 220);
  }

  function engStop(msg, ok) {
    engRunning = false;
    if (engTimer) { clearInterval(engTimer); engTimer = null; }
    $("engFill").style.width = "100%";
    setTimeout(function () {
      $("engBar").classList.add("hidden");
      $("engFill").style.width = "0%";
    }, 700);
    $("engUpdate").disabled = false;
    $("engUpdate").textContent = "UPDATE ENGINE";
    if (msg) $("engState").textContent = msg;
    if (ok === false) shake($("engineBlock"));
  }

  // About: developer name and link only appear once they are set, so no wrong spelling ships.
  function paintAbout() {
    var s;
    try { s = JSON.parse(AK.status()); } catch (e) { return; }
    if ($("aboutCode")) $("aboutCode").textContent = "v" + (s.appVersion || "-");
    if ($("aboutApp")) $("aboutApp").textContent = "AK Grab";  /* version sits in the About head, not twice */
    var name = (s.devName || "").trim(), url = (s.devUrl || "").trim();
    var row = $("devRow");
    if (!row) return;
    if (!name) { row.classList.add("hidden"); return; }
    row.classList.remove("hidden");
    $("devName").textContent = name;
    var cr = $("credit");
    if (cr) {
      cr.classList.remove("hidden");
      if ($("creditName")) $("creditName").textContent = name;
      cr.onclick = function () {
        Sfx.play("tap");
        if (url) { try { AK.openUrl(url); } catch (e) {} }
      };
    }
    var go = $("devGo");
    if (url) {
      row.classList.add("tappable");
      if (go) go.classList.remove("hidden");
      row.onclick = function () { Sfx.play("tap"); try { AK.openUrl(url); } catch (e) {} };
    } else {
      row.classList.remove("tappable");
      if (go) go.classList.add("hidden");
      row.onclick = null;
    }
  }


  var PIXELS = {
    video: ["11111111","10000001","10110001","10111001","10111001","10110001","10000001","11111111"],
    audio: ["00001100","00001110","00001100","00001100","00111100","01111100","01111000","00110000"],
    image: ["11111111","10000001","10010001","10100001","10000101","10000011","10000001","11111111"],
    file:  ["01111100","01000110","01000010","01000010","01000010","01000010","01000010","01111100"]
  };

  /* The last few finished files, under LIBRARY on the home screen. Names only, one line each,
     nothing at all when the library is empty. It exists so a short home screen has something
     real under it instead of bare space. */
  function paintRecent() {
    var box = $("homeRecent");
    if (!box) return;
    var files = [];
    try { files = JSON.parse(AK.listFiles() || "[]") || []; } catch (e) { files = []; }
    if (!files.length) { box.classList.add("hidden"); box.innerHTML = ""; return; }
    box.innerHTML = "";
    var cap = document.createElement("div");
    cap.className = "recent-cap";
    cap.textContent = "Recent";
    box.appendChild(cap);
    files.slice(0, 3).forEach(function (f) {
      var row = document.createElement("div");
      row.className = "file-row recent-row";
      var top = document.createElement("div");
      top.className = "file-top";
      var icon = document.createElement("span");
      icon.className = "ficon";
      icon.innerHTML = pixelIcon(kindOf(f.name || ""));
      var name = document.createElement("span");
      name.className = "fname";
      name.dir = "auto"; // an Arabic file name lays itself out right-to-left
      name.textContent = f.name || "";
      top.appendChild(icon);
      top.appendChild(name);
      var tag = document.createElement("span");
      tag.className = "ftype";
      tag.textContent = kindTag(f.name || "");
      top.appendChild(tag);
      row.appendChild(top);
      // the row names a file, so tapping it opens that file. It used to drop him in the library
      // and leave him to find it again.
      row.onclick = function () {
        Sfx.play("tap");
        var k = kindOf(f.name || "");
        if (k === "video" || k === "audio") {
          try { AK.playFile(f.uri, f.name || ""); return; } catch (e) { /* fall through to open */ }
        }
        AK.openFile(f.uri);
      };
      box.appendChild(row);
    });
    // a download can finish while the library is open: the strip must not paint itself back
    // on top of the list it is a preview of
    var lib = $("libPanel"), opt = $("advPanel");
    var covered = (lib && !lib.classList.contains("hidden")) || (opt && !opt.classList.contains("hidden"));
    if (!covered) box.classList.remove("hidden");
  }

  /** MP4 / MP3 / SRT on the right of a recent row, so the list says what each file is. */
  function kindTag(name) {
    var ext = (String(name || "").split(".").pop() || "").toLowerCase();
    if (ext === "m4a" || ext === "opus" || ext === "ogg") return "AUD";
    if (ext === "srt" || ext === "vtt" || ext === "ass") return "SUB";
    return (ext || "FILE").slice(0, 4).toUpperCase();
  }

  function kindOf(name) {
    var ext = (String(name || "").split(".").pop() || "").toLowerCase();
    if (/^(mp3|m4a|opus|wav|ogg)$/.test(ext)) return "audio";
    if (/^(jpg|jpeg|png|webp|gif)$/.test(ext)) return "image";
    // a subtitle sidecar is a file to open, not a video to play: the player cannot play an .srt
    if (/^(pdf|zip|apk|doc|docx|txt|epub|srt|vtt|ass)$/.test(ext)) return "file";
    return "video";
  }

  function pixelIcon(kind) {
    var rows = PIXELS[kind] || PIXELS.video;
    var svg = '<svg viewBox="0 0 8 8" width="14" height="14" shape-rendering="crispEdges" aria-hidden="true">';
    rows.forEach(function (row, y) {
      for (var x = 0; x < row.length; x++) {
        if (row.charAt(x) === "1") {
          svg += '<rect x="' + x + '" y="' + y + '" width="1" height="1" fill="currentColor"/>';
        }
      }
    });
    return svg + "</svg>";
  }

  /* ---------------- files ---------------- */
  /* ---------------- supported sites ---------------- */
  var sites = [];

  function paintSites() {
    var list = $("sitesList");
    if (!list) return;
    var q = ($("sitesSearch").value || "").trim().toLowerCase();
    var shown = q ? sites.filter(function (n) { return n.toLowerCase().indexOf(q) !== -1; }) : sites;
    $("sitesCount").textContent = sites.length ? sites.length.toLocaleString("en-US") : "-";
    list.innerHTML = "";
    if (!shown.length) {
      var empty = document.createElement("li");
      empty.className = "qual-row";
      empty.textContent = sites.length ? "No site matches that search" : "Tap Refresh to read the list from the engine";
      list.appendChild(empty);
      return;
    }
    shown.slice(0, 120).forEach(function (n) {
      var li = document.createElement("li");
      li.className = "qual-row site-row";
      li.innerHTML = '<span class="qual-meta">' + n + '</span>';
      list.appendChild(li);
    });
    if (shown.length > 120) {
      var more = document.createElement("li");
      more.className = "qual-row site-row";
      more.innerHTML = '<span class="qual-meta">+ ' + (shown.length - 120) + ' more, keep typing to narrow it</span>';
      list.appendChild(more);
    }
  }

  function loadSites() {
    var cached = "";
    try { cached = AK.cachedSites(); } catch (e) { cached = ""; }
    if (cached) {
      try { sites = JSON.parse(cached) || []; } catch (e) { sites = []; }
      paintSites();
    } else {
      try { AK.refreshSites(); } catch (e) {}
    }
  }

  function renderFiles() {
    var list = $("files");
    var all = [];
    try { all = JSON.parse(AK.listFiles() || "[]"); } catch (e) { all = []; }
    var arr = all;  // every file in the folder is in the list: nothing can hide one
    /* No file count on the library row: he does not want a download tally on screen. */
    var q = (libQuery || "").trim().toLowerCase();
    var matched = q ? arr.filter(function (f) { return String(f.name || "").toLowerCase().indexOf(q) !== -1; }) : arr;
    /* the row describes what is on screen: while a search is running it totals the matches, and
       with no match it shows no number at all instead of the whole library above an empty list */
    var totalBytes = matched.reduce(function (n, f) { return n + (f.size || 0); }, 0);
    if ($("libTotal")) $("libTotal").textContent = matched.length ? "\u00b7 " + sizeText(totalBytes) : "";
    if ($("libSearchWrap")) $("libSearchWrap").classList.toggle("hidden", !arr.length);
    // nothing saved means nothing to sort: the sort keys sat there doing nothing on an empty library
    if ($("sortChips")) $("sortChips").classList.toggle("hidden", !arr.length);
    if ($("libSearchClear")) $("libSearchClear").classList.toggle("hidden", !q);
    if (sortBy === "name") matched.sort(function (a, b) { return String(a.name || "").localeCompare(String(b.name || "")); });
    else if (sortBy === "size") matched.sort(function (a, b) { return (b.size || 0) - (a.size || 0); });
    else matched.sort(function (a, b) { return (b.addedAt || 0) - (a.addedAt || 0); });
    list.innerHTML = "";
    if ($("libNoMatch")) $("libNoMatch").classList.toggle("hidden", !(q && !matched.length));
    if (!matched.length && q) return;
    if (!matched.length) {
      var li = document.createElement("li");
      li.className = "empty-state";
      li.innerHTML = '<span class="empty-scene">' +
        '<svg viewBox="0 0 8 8" width="34" height="34" shape-rendering="crispEdges" aria-hidden="true">' +
        '<rect x="0" y="2" width="8" height="6" fill="none" stroke="currentColor"/>' +
        '<rect x="0" y="1" width="3" height="1" fill="currentColor"/>' +
        '<g class="eyes" fill="currentColor"><rect x="2" y="4" width="1" height="1"/><rect x="5" y="4" width="1" height="1"/></g>' +
        '<rect x="3" y="6" width="2" height="1" fill="currentColor"/></svg>' +
        "<span>Nothing saved yet</span><span>Paste a link to start</span></span>" +
        '<button class="btn primary empty-go" type="button">Paste a link</button>';
      // an empty library used to tell him what to do with nothing to tap: this takes him
      // back to the link box with the cursor already in it
      li.querySelector(".empty-go").onclick = function () {
        Sfx.play("tap");
        var panel = $("libPanel");
        if (panel) panel.classList.add("hidden");
        if ($("libLine")) $("libLine").classList.remove("open");
        syncRecent();
        try { window.scrollTo({ top: 0, behavior: "auto" }); } catch (e) { window.scrollTo(0, 0); }
        var u = $("url");
        if (u) { u.focus(); try { u.setSelectionRange(u.value.length, u.value.length); } catch (e) {} }
      };
      list.appendChild(li);
      return;
    }
    matched.forEach(function (f, idx) {
      var li = document.createElement("li");
      li.className = "file-row";
      li.dataset.name = f.name;
      li.style.animationDelay = (idx < 8 ? idx * 0.02 : 0.16) + "s";

      var top = document.createElement("div");
      top.className = "file-top";
      var icon = document.createElement("span");
      icon.className = "ficon";
      icon.innerHTML = pixelIcon(kindOf(f.name));
      var name = document.createElement("span");
      name.className = "fname";
      name.dir = "auto";
      name.textContent = f.name;
      top.appendChild(icon);
      top.appendChild(name);

      var meta = document.createElement("div");
      meta.className = "file-meta";
      var size = document.createElement("span");
      size.className = "fsize";
      size.textContent = sizeText(f.size);
      var actions = document.createElement("div");
      actions.className = "file-actions";
      var kind = kindOf(f.name);
      var open = document.createElement("button");
      open.className = "btn tiny ghost";
      open.textContent = (kind === "video" || kind === "audio") ? "Play" : "Open";
      open.onclick = function () {
        if (kind === "video" || kind === "audio") {
          try { AK.playFile(f.uri, f.name); } catch (e) { AK.openFile(f.uri); }
        } else {
          AK.openFile(f.uri);
        }
      };
      var share = document.createElement("button");
      share.className = "btn tiny ghost";
      share.textContent = "Share";
      share.onclick = function () { Sfx.play("share"); AK.shareFile(f.uri, f.name); };
      var del = document.createElement("button");
      del.className = "btn tiny ghost";
      del.textContent = "Delete";
      del.onclick = function () {
        if (!window.confirm("Delete " + f.name + " from the phone?")) return;
        var ok = false;
        Sfx.play("delete");
        try { ok = !!AK.deleteFile(f.uri); } catch (e) { ok = false; }
        AK.toast(ok ? "File deleted" : "Could not delete the file");
        if (ok) {
          // let the row fold away before the list is rebuilt
          li.classList.add("removing");
          setTimeout(renderFiles, 170);
        } else {
          renderFiles();
        }
      };
      var conv = document.createElement("span");
      conv.className = "fconv hidden";
      if (kind === "video" && mp3Possible()) {
        var toMp3 = document.createElement("button");
        toMp3.className = "btn tiny ghost";
        toMp3.textContent = "MP3";
        toMp3.title = "Save this video as an MP3, without downloading it again";
        toMp3.onclick = function () {
          mp3Ask(f, conv, toMp3);
        };
        actions.appendChild(toMp3);
      }
      // a file whose source link the phone still knows can be fetched again from here
      var srcUrl = "";
      try { srcUrl = AK.sourceOf(f.name) || ""; } catch (e) { srcUrl = ""; }
      if (srcUrl) {
        var again = document.createElement("button");
        again.className = "btn tiny ghost";
        again.textContent = "Again";
        again.title = "Download this link again";
        again.onclick = function () {
          Sfx.play("start");
          setLink(srcUrl);
          pickedFormat = "";
          clearError();
          beginDownload(srcUrl);
        };
        actions.appendChild(again);
      }
      actions.appendChild(open);
      actions.appendChild(share);
      actions.appendChild(del);
      // the key strip fills its row whatever the count: a fixed four-column grid left an empty
      // cell on every file with no MP3 key, so that row's keys stopped 68px short of its neighbours
      actions.style.gridTemplateColumns =
        "repeat(" + actions.querySelectorAll(".btn").length + ", minmax(0, 1fr))";
      meta.appendChild(size);
      meta.appendChild(actions);

      // tapping the name opens the file's details in place: what it is, when it landed, where it
      // came from. Nothing else on the row changes.
      var details = null;
      function toggleDetails() {
        Sfx.play("tap");
        if (details) {
          var d = details;
          details = null;
          d.classList.add("closing");
          setTimeout(function () { d.remove(); }, 120);
          return;
        }
        details = document.createElement("div");
        details.className = "file-details";
        var rows = [];
        rows.push(["Kind", kindTag(f.name)]);
        rows.push(["Size", sizeText(f.size)]);
        if (typeof f.addedAt === "number" && f.addedAt > 100000000000) {
          // the engine hands this over in milliseconds (it already multiplied DATE_ADDED by 1000)
          rows.push(["Added", new Date(f.addedAt).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric" })]);
        }
        var tr = trimOfFile(f.name);
        if (tr) rows.push(["Trimmed", tr.textContent.replace(/^TRIMMED\s*\u00b7?\s*/i, "")]);
        if (srcUrl) rows.push(["From", shortLink(srcUrl)]);
        if (f.path) rows.push(["Path", f.path]);
        details.innerHTML = rows.map(function (r) {
          return '<div class="fd-row"><span class="fd-k">' + r[0] + '</span><span class="fd-v">' + r[1] + '</span></div>';
        }).join("");
        var keys = document.createElement("div");
        keys.className = "fd-keys";
        if (f.path) {
          var cpPath = document.createElement("button");
          cpPath.className = "btn tiny ghost";
          cpPath.textContent = "Copy path";
          cpPath.onclick = function (e) {
            e.stopPropagation();
            try { AK.copy(f.path); AK.toast("Path copied"); } catch (err) { AK.toast("Could not copy the path"); }
          };
          keys.appendChild(cpPath);
        }
        if (typeof AK !== "undefined" && AK.renameFile) {
          var rn = document.createElement("button");
          rn.className = "btn tiny ghost";
          rn.textContent = "Rename";
          rn.onclick = function (e) {
            e.stopPropagation();
            openRename();
          };
          keys.appendChild(rn);
        }
        if (keys.children.length) details.appendChild(keys);

        // renaming happens in place: the field appears in the panel, nothing pops over the screen
        function openRename() {
          if (details.querySelector(".fd-rename")) return;
          var box = document.createElement("div");
          box.className = "fd-rename";
          var input = document.createElement("input");
          input.className = "input latin";
          input.value = f.name;
          input.setAttribute("aria-label", "New file name");
          var save = document.createElement("button");
          save.className = "btn tiny ghost";
          save.textContent = "Save";
          var cancel = document.createElement("button");
          cancel.className = "btn tiny ghost";
          cancel.textContent = "Cancel";
          save.onclick = function (e) {
            e.stopPropagation();
            var next = (input.value || "").trim();
            if (!next || next === f.name) { box.remove(); return; }
            var ok = false;
            try { ok = !!AK.renameFile(f.uri, f.path || "", next); } catch (err) { ok = false; }
            AK.toast(ok ? "Renamed" : "Could not rename the file");
            if (ok) renderFiles();
          };
          cancel.onclick = function (e) { e.stopPropagation(); box.remove(); };
          box.appendChild(input);
          box.appendChild(save);
          box.appendChild(cancel);
          details.appendChild(box);
          input.focus();
        }
        if (srcUrl) {
          var cp = document.createElement("button");
          cp.className = "btn tiny ghost fd-copy";
          cp.textContent = "Copy link";
          cp.onclick = function (e) {
            e.stopPropagation();
            try { AK.copy(srcUrl); AK.toast("Link copied"); } catch (err) { AK.toast("Could not copy the link"); }
          };
          details.appendChild(cp);
        }
        li.appendChild(details);
      }
      top.onclick = function () { toggleDetails(); };
      // press and hold a row for the same details: the second way people reach for them
      var holdTimer = 0;
      li.addEventListener("touchstart", function () {
        holdTimer = setTimeout(function () { holdTimer = 0; toggleDetails(); }, 550);
      }, { passive: true });
      ["touchend", "touchmove", "touchcancel"].forEach(function (ev) {
        li.addEventListener(ev, function () {
          if (holdTimer) { clearTimeout(holdTimer); holdTimer = 0; }
        }, { passive: true });
      });

      li.appendChild(top);
      var tr = trimOfFile(f.name);
      if (tr) li.appendChild(tr);
      li.appendChild(meta);
      if (conv) li.appendChild(conv);
      list.appendChild(li);
    });
  }

  /* ---------------- MP3 from a file already saved ---------------- */
  function mp3Ask(f, conv, btn) {
    /* the bitrate he picked in the panel, not a fixed 192 */
    var want = String(bitrate || "192");
    conv.classList.remove("hidden");
    conv.classList.remove("bad");
    conv.textContent = "Starting the converter\u2026";
    btn.disabled = true;
    mp3Row = conv;
    Sfx.play("tap");
    try { AK.mp3(f.uri, want); } catch (e) {
      conv.classList.add("bad");
      conv.textContent = "Could not start the converter";
      btn.disabled = false;
    }
  }

  var mp3Row = null;

  /* A file that came out of a cut says so in the library too, with the same words as the card. */
  function trimOfFile(name) {
    var raw = "";
    try { raw = AK.trimOf(name) || ""; } catch (e) { return null; }
    if (!raw) return null;
    var p = raw.split("|");
    var from = parseInt(p[0], 10) || 0, to = parseInt(p[1], 10) || 0, kept = parseInt(p[2], 10) || 0;
    var el = document.createElement("div");
    el.className = "trim-badge";
    el.textContent = "TRIMMED \u00b7 " + (to > from ? mmss(from) + " to " + mmss(to) : "part of it") + (kept ? " \u00b7 " + mmss(kept) + " kept" : "");
    return el;
  }

  /* A cut file says it is cut: the span it came from, and how long the part is. */
  function mmss(t) {
    t = Math.max(0, Math.round(t || 0));
    var m = Math.floor(t / 60), sec = t % 60;
    return m + ":" + (sec < 10 ? "0" : "") + sec;
  }
  function paintTrim(d) {
    var el = $("doneTrim");
    if (!el) return;
    d = d || {};
    if (!d.trimmed) { el.classList.add("hidden"); el.textContent = ""; return; }
    var from = d.trimFrom || 0, to = d.trimTo || 0;
    var len = d.trimSeconds || (to > from ? to - from : 0);
    var span = (to > from ? mmss(from) + " to " + mmss(to) : "part of it");
    el.textContent = "TRIMMED \u00b7 " + span + (len ? " \u00b7 " + mmss(len) + " kept" : "");
    el.classList.remove("hidden");
  }

  /* The MP3 button only exists when the converter is in the build and runs on this phone.
     No converter, no button: a control that can only end in a red line is worse than no control. */
  var mp3Ok = null;
  function mp3Possible() {
    if (mp3Ok === null) {
      try {
        var r = JSON.parse(AK.mp3Ready() || "{}");
        mp3Ok = !!r.ok;
        mp3Why = r.why || "";
      } catch (e) { mp3Ok = false; }
    }
    return mp3Ok;
  }
  var mp3Why = "";

  /* ---------------- 8-bit sound ---------------- */
  /* ---------------- sound: layered 8-bit voices ---------------- */
  var Sfx = (function () {
    var ctx = null, muted = false, master = null;

    function ensure() {
      if (!ctx) {
        try {
          ctx = new (window.AudioContext || window.webkitAudioContext)();
          master = ctx.createGain();
          master.gain.value = 0.9;
          master.connect(ctx.destination);
        } catch (e) { ctx = null; }
      }
      return ctx;
    }

    /** One voiced note: square/triangle lead with a short attack and a clean decay. */
    function note(freq, dur, at, opts) {
      var c = ensure();
      if (!c) return;
      var o = c.createOscillator();
      var g = c.createGain();
      var f = c.createBiquadFilter();
      var t = c.currentTime + at;
      o.type = (opts && opts.type) || "square";
      o.frequency.setValueAtTime(freq, t);
      if (opts && opts.to) o.frequency.exponentialRampToValueAtTime(Math.max(30, opts.to), t + dur);
      f.type = "lowpass";
      f.frequency.setValueAtTime((opts && opts.cut) || 5200, t);
      var peak = (opts && opts.gain) || 0.05;
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(peak, t + 0.008);
      g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
      o.connect(f); f.connect(g); g.connect(master || c.destination);
      o.start(t);
      o.stop(t + dur + 0.03);
    }

    /** A tiny noise burst, for clicks and shakers. */
    function noise(dur, at, gain, highpass) {
      var c = ensure();
      if (!c) return;
      var len = Math.max(1, Math.floor(c.sampleRate * dur));
      var buf = c.createBuffer(1, len, c.sampleRate);
      var data = buf.getChannelData(0);
      for (var i = 0; i < len; i++) data[i] = (Math.random() * 2 - 1) * (1 - i / len);
      var src = c.createBufferSource();
      src.buffer = buf;
      var f = c.createBiquadFilter();
      f.type = "highpass";
      f.frequency.value = highpass || 1800;
      var g = c.createGain();
      g.gain.value = gain || 0.03;
      src.connect(f); f.connect(g); g.connect(master || c.destination);
      src.start(c.currentTime + at);
    }

    function play(kind) {
      if (muted) return;
      var c = ensure();
      if (!c) return;
      if (c.state === "suspended") { try { c.resume(); } catch (e) {} }

      if (kind === "tap") {
        // a small jump: square that hops up in pitch
        note(520, 0.07, 0, { gain: 0.05, to: 900, cut: 4800 });
        return;
      }
      if (kind === "select") {
        // picking something: two quick steps up
        note(880, 0.045, 0, { gain: 0.045 });
        note(1180, 0.05, 0.05, { gain: 0.045 });
        return;
      }
      if (kind === "coin") {
        // the classic two-note coin
        note(988, 0.07, 0, { gain: 0.055, cut: 7000 });
        note(1319, 0.30, 0.07, { gain: 0.055, cut: 7000 });
        return;
      }
      if (kind === "success" || kind === "start") {
        // power-up: a rising sweep with a bass under it
        note(392, 0.10, 0, { gain: 0.05, to: 523 });
        note(523, 0.10, 0.09, { gain: 0.05, to: 659 });
        note(659, 0.10, 0.18, { gain: 0.05, to: 784 });
        note(784, 0.16, 0.27, { gain: 0.05, to: 1046 });
        note(196, 0.34, 0, { type: "triangle", gain: 0.05, cut: 900 });
        return;
      }
      if (kind === "done") {
        // level cleared: coin, then a three-note flourish
        note(988, 0.06, 0, { gain: 0.05, cut: 7000 });
        note(1319, 0.14, 0.06, { gain: 0.05, cut: 7000 });
        note(1046, 0.10, 0.22, { gain: 0.045 });
        note(1319, 0.10, 0.32, { gain: 0.045 });
        note(1568, 0.22, 0.42, { gain: 0.05, cut: 6500 });
        note(262, 0.30, 0.22, { type: "triangle", gain: 0.05, cut: 900 });
        noise(0.05, 0.42, 0.018, 3400);
        return;
      }
      if (kind === "error") {
        // a miss: two falling buzzes with a wobble
        note(233, 0.14, 0, { gain: 0.06, to: 175, cut: 1300 });
        note(175, 0.18, 0.13, { gain: 0.06, to: 116, cut: 1100 });
        note(155, 0.20, 0.26, { gain: 0.05, to: 98, cut: 1000 });
        noise(0.03, 0, 0.02, 900);
        return;
      }
      if (kind === "toggle") {
        note(660, 0.05, 0, { gain: 0.04 });
        note(990, 0.06, 0.05, { gain: 0.04 });
        return;
      }
      if (kind === "open") {
        // a panel opening: three steps up, like a menu sliding in
        note(392, 0.055, 0, { gain: 0.045, cut: 4200 });
        note(587, 0.06, 0.05, { gain: 0.045, cut: 4600 });
        note(784, 0.09, 0.11, { gain: 0.05, cut: 5200 });
        return;
      }
      if (kind === "close") {
        // and closing: two steps down
        note(784, 0.05, 0, { gain: 0.04, cut: 4200 });
        note(523, 0.07, 0.045, { gain: 0.04, cut: 3600 });
        return;
      }
      if (kind === "tab") {
        // switching a tab: a hard double blip
        note(1046, 0.035, 0, { gain: 0.042, cut: 6000 });
        note(1046, 0.03, 0.055, { gain: 0.03, cut: 6000 });
        return;
      }
      if (kind === "copy") {
        // copied: two quick notes up
        note(1174, 0.04, 0, { gain: 0.045, cut: 6500 });
        note(1568, 0.06, 0.05, { gain: 0.045, cut: 6500 });
        return;
      }
      if (kind === "type") {
        // a key landing: one very short click, no pitch
        noise(0.012, 0, 0.02, 2600);
        note(1400 + Math.random() * 260, 0.018, 0, { gain: 0.022, cut: 7000 });
        return;
      }
      if (kind === "cancel") {
        // stopping: a short fall, no drama
        note(523, 0.07, 0, { gain: 0.045, to: 330, cut: 3200 });
        note(330, 0.09, 0.06, { gain: 0.04, to: 196, cut: 2600 });
        return;
      }
      if (kind === "delete") {
        // a thing removed: a hard downward crunch
        noise(0.05, 0, 0.03, 1200);
        note(392, 0.06, 0, { gain: 0.05, to: 147, cut: 2200 });
        return;
      }
      if (kind === "share") {
        // handing something off: two notes up and away
        note(784, 0.05, 0, { gain: 0.04, cut: 5600 });
        note(1174, 0.09, 0.05, { gain: 0.04, cut: 6200 });
        return;
      }
      if (kind === "library") {
        // opening the shelf: a page-turn sweep
        noise(0.06, 0, 0.022, 2200);
        note(440, 0.08, 0, { gain: 0.04, to: 660, cut: 4200 });
        return;
      }
      if (kind === "scroll") {
        // a scroll notch: the quietest tick in the set
        noise(0.01, 0, 0.012, 3200);
        return;
      }
      if (kind === "refresh") {
        // syncing the engine: a two-step up with a tick under it
        note(660, 0.05, 0, { gain: 0.04, cut: 5000 });
        note(880, 0.07, 0.05, { gain: 0.04, cut: 5400 });
        noise(0.012, 0.05, 0.012, 3000);
        return;
      }
      if (kind === "picker") {
        // a picker opening: three fast ascending blips
        note(784, 0.03, 0, { gain: 0.04, cut: 6000 });
        note(988, 0.03, 0.035, { gain: 0.04, cut: 6000 });
        note(1174, 0.05, 0.07, { gain: 0.04, cut: 6400 });
        return;
      }
      if (kind === "queue") {
        // adding to the queue: a soft double knock
        note(330, 0.05, 0, { gain: 0.045, cut: 2600 });
        note(330, 0.05, 0.08, { gain: 0.035, cut: 2600 });
        return;
      }
      if (kind === "milestone") {
        // a quarter of the file: one bright blip, no fanfare
        note(1319, 0.05, 0, { gain: 0.045, cut: 6500 });
        note(1760, 0.09, 0.05, { gain: 0.038, cut: 6800 });
        return;
      }
    }

    return {
      play: play,
      setMuted: function (m) { muted = !!m; },
      isMuted: function () { return muted; }
    };
  })();

  /** The panel reads as a menu: each label and its value keys become one row. */
  function buildMenuRows() {
    ["advPanel", "extrasPanel"].forEach(function (id) {
      var root = $(id);
      if (!root) return;
      [].slice.call(root.querySelectorAll(".label")).forEach(function (lab) {
        if (lab.dataset.rowed === "1" || !lab.parentNode) return;
        var nxt = lab.nextElementSibling;
        if (!nxt || !(nxt.classList.contains("chips") || nxt.classList.contains("row") || nxt.classList.contains("input"))) return;
        var row = document.createElement("div");
        row.className = "menu-row";
        lab.parentNode.insertBefore(row, lab);
        row.appendChild(lab);
        var n = row.nextSibling;
        while (n && n.nodeType === 1 && (n.classList.contains("chips") || n.classList.contains("row") || n.classList.contains("input"))) {
          var after = n.nextSibling;
          row.appendChild(n);
          n = after;
        }
        lab.dataset.rowed = "1";
      });
    });
  }

  /** The header sprite reads the app's mood: idle, working, done, error. */
  function mood(kind) {
    var b = document.body;
    b.classList.remove("s-work", "s-done", "s-err");
    if (kind) b.classList.add("s-" + kind);
  }

  /** The phone on silent means the game sounds stay quiet, even with Sound: on. */
  function respectSilent() {
    try {
      if (window.AK && AK.isSilent && AK.isSilent()) Sfx.setMuted(true);
    } catch (e) {}
  }

  /* ---------------- remembered choices ---------------- */
  var PREF_KEY = "akgrab.prefs";
  var sortBy = "new";
  var libQuery = "";   // what the library search box is filtering by
  var queuePicks = {};        // url -> {quality, formatId, mode} chosen on the queue card
  var queuePickFor = "";       // the link whose picker is open, empty when the picker is a normal download
  var downloadCount = 0;
  var streak = 0;
  var lastDay = "";
  var hidden = [];
  var perSite = {};          // host -> remembered height (0 = auto)
  var audioBySite = {};      // host -> { key: "192mp3", ... } the audio pick used there
  var wifiOnly = false;

  function savePrefs() {
    try {
      localStorage.setItem(PREF_KEY, JSON.stringify({
        mode: mode, quality: quality, audioFormat: audioFormat, bitrate: bitrate, playlist: playlist,
        sort: sortBy, muted: Sfx.isMuted(), downloads: downloadCount,
        streak: streak, lastDay: lastDay, perSite: perSite, audioBySite: audioBySite
      }));
    } catch (e) {}
  }

  /** Letters land one at a time, like an arcade scoreboard printing a name. */
  function typeOut(el, text, speed) {
    if (!el) return;
    var full = String(text || "");
    clearInterval(el._type);
    el.textContent = "";
    // One character at a time is the look, but a 120-character title would take three
    // seconds to appear on the DONE card. Long names type faster so the whole line lands
    // inside about a second, and short ones keep the original pace.
    var base = speed || 28;
    var per = Math.max(6, Math.min(base, Math.round(700 / Math.max(1, full.length))));
    var i = 0;
    el._type = setInterval(function () {
      i++;
      el.textContent = full.slice(0, i);
      if (i >= full.length) clearInterval(el._type);
    }, per);
  }

  /** Numbers tick up in whole steps, like an arcade score. */
  function countTo(el, from, to, tail) {
    if (!el) return;
    if (from === to || Math.abs(to - from) > 20) {
      el.textContent = to + (tail || "");
      return;
    }
    var step = to > from ? 1 : -1;
    var n = from;
    clearInterval(el._tick);
    el._tick = setInterval(function () {
      n += step;
      el.textContent = n + (tail || "");
      if (n === to) clearInterval(el._tick);
    }, 90);
  }

  var shownCount = -1;

  function paintCount() {
    var el = $("dlCount");
    if (!el) return;
    // No download tally on screen - he asked for it twice ("عدد الدوانلودز فوق"). The streak is
    // the game part and stays; with no streak there is nothing to count, so the row stays quiet.
    if ($("topMeta")) $("topMeta").classList.remove("hidden");
    var show = streak > 1;
    el.classList.toggle("hidden", !show);
    if (show) el.textContent = streak + "-day streak";
  }

  function bumpStreak() {
    var today = new Date().toISOString().slice(0, 10);
    if (lastDay === today) return;
    var y = new Date(Date.now() - 86400000).toISOString().slice(0, 10);
    streak = lastDay === y ? streak + 1 : 1;
    lastDay = today;
  }

  function loadPrefs() {
    var p = {};
    try { p = JSON.parse(localStorage.getItem(PREF_KEY) || "{}"); } catch (e) { p = {}; }
    if (p.mode) mode = p.mode;
    if (p.quality) quality = p.quality;
    if (p.audioFormat) audioFormat = p.audioFormat;
    if (p.bitrate) bitrate = p.bitrate;
    if (typeof p.playlist === "boolean") playlist = p.playlist;
    if (p.sort) sortBy = p.sort;
    if (typeof p.downloads === "number") downloadCount = p.downloads;
    if (typeof p.streak === "number") streak = p.streak;
    if (typeof p.lastDay === "string") lastDay = p.lastDay;
    // "hidden" was a list of files the old clear button took out of the library. The control is
    // gone, so a stored flag must not keep any file of his out of sight - and the flag is wiped
    // from his storage on this first load, not just ignored.
    hidden = [];
    if (Object.prototype.hasOwnProperty.call(p, "hidden")) {
      delete p.hidden;
      try { localStorage.setItem(PREF_KEY, JSON.stringify(p)); } catch (e) {}
    }
    if (p.perSite && typeof p.perSite === "object") perSite = p.perSite;
    if (p.audioBySite && typeof p.audioBySite === "object") audioBySite = p.audioBySite;
    Sfx.setMuted(!!p.muted);
    var sb = $("soundState");
    if (sb) sb.textContent = Sfx.isMuted() ? "off" : "on";
    pick($("sortChips"), "data-sort", sortBy);
    paintCount();

    function pick(box, attr, value) {
      var el = box && box.querySelector('.chip[' + attr + '="' + value + '"]');
      if (!el) return;
      [].forEach.call(box.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      el.classList.add("active");
    }
    pick($("modeChips"), "data-mode", mode);
    pick($("qualityChips"), "data-q", quality);
    pick($("fmtChips"), "data-fmt", audioFormat);
    pick($("bitrateChips"), "data-b", bitrate);
    pick($("plChips"), "data-pl", playlist ? "1" : "0");
    $("qualityWrap").classList.toggle("hidden", mode === "audio");
    if ($("subsWrap")) $("subsWrap").classList.toggle("hidden", mode === "audio");
    if ($("sponsorWrap")) $("sponsorWrap").classList.toggle("hidden", mode === "audio");
    $("audioWrap").classList.toggle("hidden", mode !== "audio");
    $("bitrateWrap").classList.toggle("hidden", audioFormat === "m4a");
    paintSharePanel();
    loadRange();
    paintRange();
    loadTrimAndName();
    paintTrimRow();
    paintSubs();
    paintSponsor();
    paintOptTab(optTab);
    paintSite(($("url") && $("url").value) || "");
    try { wifiOnly = !!AK.wifiOnly(); } catch (e) { wifiOnly = false; }
    var wc = $("wifiChip");
    if (wc) wc.classList.toggle("active", wifiOnly);
  }

  /** "Share opens: Panel / Full app" */
  function paintSharePanel() {
    var on = true;
    try { on = AK.sharePanel(); } catch (e) { on = true; }
    var box = $("shareChips");
    if (!box) return;
    [].forEach.call(box.querySelectorAll(".chip"), function (c) {
      c.classList.toggle("active", (c.getAttribute("data-panel") === "1") === !!on);
    });
  }

  /* ---------------- download ---------------- */
  function start() {
    clearError();
    var url = ($("url").value || "").trim();
    if (!/^https?:\/\//i.test(url)) {
      showError("Link must start with http or https");
      return;
    }
    var cut = trimProblem() || rangeProblem();
    if (cut) { showError(cut); return; }
    var many = linksIn(url);
    if (many.length > 1) {
      startQueue(many);
      return;
    }
    // Always show the real qualities of this link first; nothing is chosen for the user.
    requestFormats(url);
  }

  /** A playlist range whose last item is before its first downloads nothing: catch it like the cut. */
  function rangeProblem() {
    if (!playlist) return "";
    var a = parseInt($("plFrom").value, 10);
    var b = parseInt($("plTo").value, 10);
    if (!isNaN(a) && !isNaN(b) && a > 0 && b > 0 && b < a) return "The last item has to be after the first";
    return "";
  }

  /** A cut whose end is not after its start cannot produce a file: catch it before anything starts. */
  function trimProblem() {
    if (typeof trimOn !== "function" || !trimOn()) return "";
    var a = toSeconds($("trimFrom").value);
    var b = toSeconds($("trimTo").value);
    if (b > 0 && a > 0 && b <= a) return "The end has to be after the start";
    return "";
  }

  /** Wi-Fi only is a promise about every download, not only queues. */
  function blockedByWifiOnly() {
    if (!wifiOnly) return false;
    var net = "other";
    try { net = AK.network(); } catch (e) { net = "other"; }
    if (net !== "mobile") return false;
    showError("Wi-Fi only is on. Connect to Wi-Fi, or turn the switch off.");
    return true;
  }

  /** Refuse a file that cannot fit: the phone says how much room is left where downloads land. */
  function spaceProblem(need) {
    if (!need || need <= 0) return "";
    var free = 0;
    try { free = AK.freeSpace ? AK.freeSpace() : 0; } catch (e) { free = 0; }
    if (!free || free <= 0) return "";
    if (need < free) return "";
    return "Not enough space. This file needs about " + sizeText(need) +
      " and the phone has " + sizeText(free) + " free.";
  }

  /** Is the engine up? Unknown answers let the engine speak for itself rather than blocking. */
  function engineReady() {
    try { return !!JSON.parse(AK.status() || "{}").ready; } catch (e) { return true; }
  }

  /**
   * The engine unpacks on first launch and on an update. A download started before it is up used to
   * put a progress card on screen and then sit at 0% with nothing said, because the failure came back
   * as a generic "could not finish this link". Wait for it, and if it never comes up, say so.
   */
  function whenEngineReady(then) {
    var tries = 0;
    (function wait() {
      if (engineReady()) { then(); return; }
      if (tries === 1) AK.toast("Starting the engine");
      tries++;
      if (tries <= 40) { setTimeout(wait, 500); return; }
      setBusy(false);
      showError("The engine is still starting. It finishes setting up on first launch; wait a few seconds and tap Download again.");
    })();
  }

  function beginDownload(url) {
    if (!engineReady()) { whenEngineReady(function () { beginDownload(url); }); return; }
    // a single download used to walk straight past the switch: the queue checked it, this did not
    if (blockedByWifiOnly()) { setBusy(false); return; }
    var cut = trimProblem() || rangeProblem();
    if (cut) { setBusy(false); showError(cut); return; }
    Sfx.play("start");
    setBusy(true);
    $("doneCard").classList.add("hidden");
    $("progCard").classList.remove("hidden");
    mood("work");
    $("progTitle").textContent = mode === "audio" ? "Downloading audio" : "Downloading video";
    $("progPct").textContent = "0%";
    window._akPct = 0;
    $("progEta").textContent = "";
    $("barFill").style.width = "0%";
    $("log").textContent = "";
    AK.download(url, mode, quality, audioFormat, bitrate, playlist, pickedFormat, !!($("diag") && $("diag").checked));
  }

  /* ---------------- quality picker ---------------- */
  var formatUrl = "";   // the link the rows on screen describe

  function requestFormats(url) {
    formatUrl = String(url || "").trim();
    $("qualList").innerHTML = "";
    $("qualHint").textContent = "Reading the formats this link offers\u2026";
    $("qualTitle").textContent = "Choose quality";
    $("qualCard").classList.remove("hidden");
    Sfx.play("picker");
    $("qualCard").scrollIntoView({ behavior: "smooth", block: "center" });
    AK.formats(url);
  }

  /** "https://www.youtube.com/watch?v=x" -> "youtube.com" */
  /** Every link in the box. More than one turns the download into a queue. */
  function linksIn(text) {
    var m = String(text || "").match(/https?:\/\/[^\s"']+/gi);
    return m ? m : [];
  }

  /** Three links from the same site look identical when the tail is cut off, and the tail is what tells them apart. */
  function shortLink(u) {
    var s = String(u || "").replace(/^https?:\/\//, "");
    if (s.length <= 30) return s;
    var host = s.split("/")[0].replace(/^www\./, "");
    var tail = s.slice(-12);
    // the middle of a link says nothing; the site and the id at the end are what tell two links apart
    return host + "\u2026" + tail;
  }

  function paintQueue(urls) {
    var list = $("queueList");
    if (!list) return;
    var stopBtn = $("queueStop");
    if (stopBtn) stopBtn.classList.remove("hidden");
    if ($("queueRetryFailed")) $("queueRetryFailed").classList.add("hidden");
    list.innerHTML = "";
    urls.forEach(function (u, i) {
      var li = document.createElement("li");
      li.className = "qual-row q-item";
      li.id = "q" + i;
      li.setAttribute("data-url", u);
      li.onclick = function () {
        if (rowDone(u)) {
          // a phone cannot hover a title attribute: the reason this link failed was unreachable
          var why = li.getAttribute("data-why");
          if (why) AK.toast(why);
          return;                                   // finished links have nothing left to choose
        }
        Sfx.play("tap");
        queuePickFor = u;
        requestFormats(u);
      };
      li.innerHTML = '<span class="qual-res">' + (i + 1) + '</span>' +
        '<span class="q-mark" aria-hidden="true">' + QMARK.waiting + '</span>' +
        '<span class="qual-meta">' + shortLink(u) + '</span>' +
        '<span class="qual-size q-state">waiting</span>';
      list.appendChild(li);
    });
    $("queueCard").classList.remove("hidden");
    // after the card is laid out, not before: the cue depends on the list's real height
    setTimeout(paintQueueMore, 0);
  }

  var QMARK = {
    // waiting carries no mark: the word "waiting" already says it, and the dot pair next to the
    // row number read as a colon ("1 :")
    waiting: '',
    running: '<svg viewBox="0 0 8 8" width="12" height="12" shape-rendering="crispEdges" aria-hidden="true"><rect x="3" y="0" width="2" height="4" fill="currentColor"/><rect x="2" y="4" width="4" height="1" fill="currentColor"/><rect x="3" y="5" width="2" height="2" fill="currentColor"/></svg>',
    done: '<svg viewBox="0 0 8 8" width="12" height="12" shape-rendering="crispEdges" aria-hidden="true"><rect x="1" y="4" width="1" height="1" fill="currentColor"/><rect x="2" y="5" width="1" height="1" fill="currentColor"/><rect x="3" y="4" width="1" height="1" fill="currentColor"/><rect x="4" y="3" width="1" height="1" fill="currentColor"/><rect x="5" y="2" width="1" height="1" fill="currentColor"/><rect x="6" y="1" width="1" height="1" fill="currentColor"/></svg>',
    failed: '<svg viewBox="0 0 8 8" width="12" height="12" shape-rendering="crispEdges" aria-hidden="true"><rect x="3" y="1" width="2" height="4" fill="currentColor"/><rect x="3" y="6" width="2" height="1" fill="currentColor"/></svg>',
    stopped: '<svg viewBox="0 0 8 8" width="12" height="12" shape-rendering="crispEdges" aria-hidden="true"><rect x="2" y="2" width="4" height="4" fill="currentColor"/></svg>'
  };

  /** True once a link in the queue has finished, so its row stops offering a quality. */
  function rowDone(url) {
    var row = null;
    [].forEach.call(document.querySelectorAll("#queueList .q-item"), function (r) {
      if (r.getAttribute("data-url") === url) row = r;
    });
    if (!row) return false;
    var st = (row.querySelector(".q-state") || {}).textContent || "";
    return /done|failed|stopped/i.test(st);
  }

  /** A pick made on the queue card: remember it for that link and say so on its row. */
  function saveQueuePick(label) {
    var url = queuePickFor;
    queuePickFor = "";
    if (!url) return false;
    if (label) {
      queuePicks[url] = label;
      // the queue is already running: tell the engine now, so the pick applies when this link's turn comes
      try { AK.setQueuePick(url, label.quality, label.formatId || "", label.mode || "video"); } catch (e) {}
    }
    var row = null;
    [].forEach.call(document.querySelectorAll("#queueList .q-item"), function (r) {
      if (r.getAttribute("data-url") === url) row = r;
    });
    if (row) {
      var tag = row.querySelector(".q-pick");
      if (!tag) {
        tag = document.createElement("span");
        tag.className = "q-pick";
        row.appendChild(tag);
      }
      tag.textContent = label ? (label.mode === "audio" ? "MP3" : label.text) : "";
    }
    $("qualCard").classList.add("hidden");
    return true;
  }

  function queueState(index, state, msg) {
    var row = $("q" + index);
    if (!row) return;
    var tag = row.querySelector(".q-state");
    var key = state === "canceled" ? "stopped" : state;
    tag.textContent = key;
    var mark = row.querySelector(".q-mark");
    if (mark && QMARK[key]) {
      mark.innerHTML = QMARK[key];
      row.classList.remove("q-land");
      void row.offsetWidth;
      row.classList.add("q-land");
    }
    row.classList.toggle("q-run", state === "running");
    row.classList.toggle("q-stop", state === "canceled");
    row.classList.toggle("q-ok", state === "done");
    row.classList.toggle("q-bad", state === "failed");
    // a playlist where three items failed should not need three taps on three rows
    var rf = $("queueRetryFailed");
    if (rf) rf.classList.toggle("hidden", !document.querySelector("#queueList .q-item.q-bad"));
    if (msg && state === "failed") {
      row.setAttribute("data-why", msg);
      // the reason goes on the row itself, not only behind a tap: a batch of ten where three failed
      // showed three red rows and no way to learn why without tapping each one
      var meta = row.querySelector(".qual-meta");
      meta.title = msg;
      var why = String(msg).replace(/\s+/g, " ").replace(/^\s+|\s+$/g, "").replace(/[.。]\s*$/, "");
      if (why.length > 60) why = why.slice(0, 57).replace(/\s+\S*$/, "") + "...";
      meta.textContent = shortLink(row.getAttribute("data-url") || "") + " \u00b7 " + why;
    }
    if (state === "failed" && !row.querySelector(".q-retry")) {
      var btn = document.createElement("button");
      btn.className = "btn tiny ghost q-retry";
      btn.textContent = "Retry";
      btn.onclick = function (ev) {
        // the tap must not fall through to the row, which would also open the pick sheet
        if (ev) ev.stopPropagation();
        var url = row.getAttribute("data-url") || "";
        if (!url) return;
        setLink(url);
        AK.toast("Retrying this link");
        clearError();
        pickedFormat = "";
        beginDownload(url);
      };
      // the key gets its own grid cell; inside the link cell it overlapped the link text
      row.classList.add("q-has-key");
      row.appendChild(btn);
    }
  }

  function startQueue(urls) {
    if (blockedByWifiOnly()) return;
    if (!engineReady()) { whenEngineReady(function () { startQueue(urls); }); return; }
    clearError();
    paintQueue(urls);
    setBusy(true);
    try {
      AK.queue(JSON.stringify(urls), mode, quality, audioFormat, bitrate, playlist, !!($("diag") && $("diag").checked), JSON.stringify(queuePicks));
    } catch (e) {
      showError("Could not start the queue");
      setBusy(false);
    }
  }

  var HOST_ALIAS = {
    "youtu.be": "youtube.com",
    "music.youtube.com": "youtube.com",
    "vt.tiktok.com": "tiktok.com",
    "vm.tiktok.com": "tiktok.com",
    "pin.it": "pinterest.com",
    "fb.watch": "facebook.com",
    "x.com": "twitter.com"
  };

  /** The site a link belongs to: short links count as the site they open. */
  function hostOf(link) {
    try {
      var h = String(new URL(link).hostname).toLowerCase()
        .replace(/^www\./, "").replace(/^m\./, "").replace(/^mobile\./, "");
      return HOST_ALIAS[h] || h;
    } catch (e) {
      return "";
    }
  }

  /** Remembers the audio pick used on this site, so it sits on top next time. */
  function rememberAudio(key) {
    var host = hostOf(($("url").value || "").trim());
    if (!host || !key) return;
    audioBySite[host] = { key: key };
    savePrefs();
  }

  /** Remembers the height the user picked on this site, so next time it sits on top. */
  function rememberSite(height) {
    var host = hostOf(($("url").value || "").trim());
    if (!host) return;
    perSite[host] = height;
    savePrefs();
  }

  /** The picker list scrolls; say so while there is more under the fold. */
  function paintMore() {
    var list = $("qualList"), cue = $("qualMore");
    if (!list || !cue) return;
    var more = list.scrollHeight - list.clientHeight - list.scrollTop > 4;
    cue.classList.toggle("hidden", !more);
  }

  /** The queue list scrolls once there are more links than fit: say so, like the picker does. */
  function paintQueueMore() {
    var list = $("queueList"), cue = $("queueMore");
    if (!list || !cue) return;
    var more = list.scrollHeight - list.clientHeight - list.scrollTop > 4;
    cue.classList.toggle("hidden", !more);
  }

  var thinList = false;   // the last formats answer came from a short ladder, not a full one

  function renderFormats(list, title, duration) {
    var secs = Number(duration) || 0;
    var fullSecs = secs;
    // a cut shortens the file, so the estimates follow the cut
    if (secs > 0 && typeof trimOn === "function" && trimOn()) {
      var ta = parseClock($("trimFrom").value);
      var tb = parseClock($("trimTo").value);
      var cut = (tb !== null ? tb : secs) - (ta !== null ? ta : 0);
      if (cut > 0 && cut < secs) secs = cut;
    }
    var box = $("qualList");
    box.innerHTML = "";
    $("qualTitle").textContent = title ? title.slice(0, 42) : "Choose quality";
    var thumb = $("qualThumb");
    if (thumb) {
      if (lastThumb) { thumb.src = lastThumb; thumb.classList.remove("hidden"); }
      else { thumb.removeAttribute("src"); thumb.classList.add("hidden"); }
    }
    var host = hostOf(($("url").value || "").trim());
    var lastH = perSite[host] || 0;
    var lastHere = lastH ? list.filter(function (f) { return f.height === lastH; })[0] : null;
    // A line of instruction under the title every single time is noise: the rows say what they
    // are. It stays only when it carries something he does not already see.
    if (!list.length) {
      $("qualHint").textContent = "This link does not list separate qualities. The app will use the best available.";
      $("qualHint").classList.remove("hidden");
    } else if (thinList) {
      // the engine says it got a short ladder (a client that only offers a couple of heights).
      // Saying so is the difference between "this is all it has" and "the app lost the rest".
      $("qualHint").textContent = "This link lists only a few qualities. AUTO still works.";
      $("qualHint").classList.remove("hidden");
    } else if (lastHere) {
      $("qualHint").textContent = "Last time on " + host + " you picked " + lastHere.height + "p. It is on top.";
      $("qualHint").classList.remove("hidden");
    } else {
      $("qualHint").classList.add("hidden");
    }

    // only entries with a height are video choices: an audio-only stream from the same list
    // used to be rendered as a video row and printed "undefinedp" in the picker
    var videoList = list.filter(function (f) { return f && f.height; });
    // Two rows that read the same on screen (same height, container, codec and fps) are the same
    // choice to him, even when one is a single file and the other needs a merge: the sheet showed
    // "360p / mp4 \u00b7 avc1 \u00b7 30fps \u00b7 with audio" twice, 32.1 MB and 26.4 MB, with nothing
    // saying why they differ. Keep one per visible key, and keep the single-file one when there is one.
    var seenKey = {}, deduped = [];
    videoList.forEach(function (f) {
      var key = [f.height, f.ext || "", String(f.vcodec || "").split(".")[0], f.fps || 0].join("|");
      if (!(key in seenKey)) { seenKey[key] = f; deduped.push(f); return; }
      if (!seenKey[key].muxed && f.muxed) {
        deduped[deduped.indexOf(seenKey[key])] = f;
        seenKey[key] = f;
      }
    });
    // qualities read top-down: tall first, then the faster frame rate, then the bigger file.
    // the engine hands them over in its own order, which put 480p under 360p.
    deduped.sort(function (a, b) {
      return (b.height - a.height) || ((b.fps || 0) - (a.fps || 0)) || ((b.size || 0) - (a.size || 0));
    });
    list = deduped;
    // the kept row may not be the one the height pointed at before the duplicates went
    if (lastH) lastHere = list.filter(function (f) { return f.height === lastH; })[0] || null;

    var auto = document.createElement("li");
    auto.className = "qual-row qual-auto";
    auto.innerHTML = '<span class="qual-res">AUTO</span>' +
      '<span class="qual-meta">best video + best audio</span>';
    auto.onclick = function () {
      if (queuePickFor) {
        Sfx.play("select");
        saveQueuePick({ text: "AUTO", quality: "0", formatId: "", mode: "video" });
        return;
      }
      Sfx.play("select");
      markChosen(auto);
      mode = "video";
      pickedFormat = "";
      rememberSite(0);
      $("qualCard").classList.add("hidden");
      beginDownload(formatUrl || ($("url").value || "").trim());
    };
    box.appendChild(auto);

    var ordered = list.slice();
    if (lastHere) {
      ordered = [lastHere].concat(list.filter(function (f) { return f !== lastHere; }));
    }
    ordered.forEach(function (f, i) {
      var li = document.createElement("li");
      li.className = "qual-row" + (f === lastHere ? " qual-last" : "");
      li.style.animationDelay = (i * 0.035).toFixed(3) + "s";
      // one format without a codec field used to throw here and take the whole picker down
      // with it: every row after it never got built and the card stayed hidden
      // with a cut on, the video size shrinks with the cut too
      var vsize = f.size || 0;
      if (vsize > 0 && fullSecs > 0 && secs > 0 && secs < fullSecs) {
        vsize = Math.round(vsize * secs / fullSecs);
      }
      // a cut row says so in words: the old "~" in front of the number sits at mid height in the
      // 8-bit font and read as a minus sign, so every estimate looked like a negative size
      var meta = [f.ext || "", String(f.vcodec || "").split(".")[0], f.fps ? f.fps + "fps" : "", "with audio",
        (vsize > 0 && vsize !== f.size) ? "cut" : ""]
        .filter(Boolean).join(" \u00b7 ");
      li.innerHTML = '<span class="qual-res">' + f.height + 'p</span>' +
        '<span class="qual-meta">' + meta + '</span>' +
        '<span class="qual-size">' + (vsize ? sizeText(vsize) : "") + '</span>';
      li.onclick = function () {
        if (queuePickFor) {
          Sfx.play("select");
          saveQueuePick({ text: f.height + "p", quality: String(f.height), formatId: f.id, mode: "video" });
          return;
        }
        var noRoom = spaceProblem(vsize);
        if (noRoom) {
          // the sheet steps aside so the message is the only thing on screen
          Sfx.play("error");
          $("qualCard").classList.add("hidden");
          showError(noRoom);
          return;
        }
        Sfx.play("select");
        markChosen(li);
        mode = "video";
        pickedFormat = f.id;
        rememberSite(f.height);
        $("qualCard").classList.add("hidden");
        beginDownload(formatUrl || ($("url").value || "").trim());
      };
      box.appendChild(li);
    });

    paintMore();
    var audioHead = document.createElement("li");
    audioHead.className = "qual-row qual-head";
    audioHead.innerHTML = '<span class="qual-meta">Audio only</span>';
    box.appendChild(audioHead);

    var audioChoices = [["320", "mp3", "MP3 \u00b7 highest"], ["192", "mp3", "MP3 \u00b7 balanced"],
     ["128", "mp3", "MP3 \u00b7 smallest"], ["0", "m4a", "audio \u00b7 m4a container"]];
    var lastAudio = (audioBySite[host] || {}).key || "";
    if (lastAudio) {
      audioChoices = audioChoices.slice().sort(function (a, b) {
        var ka = a[0] === "0" ? "m4a" : a[0] + "mp3";
        var kb = b[0] === "0" ? "m4a" : b[0] + "mp3";
        return (ka === lastAudio ? 0 : 1) - (kb === lastAudio ? 0 : 1);
      });
    }
    audioChoices.forEach(function (a, ai) {
      var akey = a[0] === "0" ? "m4a" : a[0] + "mp3";
        var li = document.createElement("li");
        li.className = "qual-row" + (akey === lastAudio ? " qual-last" : "");
        li.style.animationDelay = (Math.min(ordered.length + ai, 12) * 0.035).toFixed(3) + "s";
        // an audio size estimate from the bitrate and the length the engine reported
        var kbps = a[0] === "0" ? 128 : parseInt(a[0], 10);
        var est = secs > 0 ? Math.round(kbps * 1000 / 8 * secs) : 0;
        // every other big yellow number on this sheet is a resolution, so the bitrate says
        // what it is: 320k, not a bare 320 that reads as another video quality
        li.innerHTML = '<span class="qual-res">' + (a[0] === "0" ? "M4A" : a[0] + 'k') + '</span>' +
          '<span class="qual-meta">' + a[2] + '</span>' +
          '<span class="qual-size">' + (est > 0 ? sizeText(est) : "") + '</span>';
        li.onclick = function () {
          if (queuePickFor) {
            Sfx.play("select");
            saveQueuePick({ text: (a[0] === "0" ? "M4A" : a[0] + 'k MP3'), quality: a[0], formatId: "", mode: "audio" });
            return;
          }
          var noRoom = spaceProblem(est);
          if (noRoom) {
            Sfx.play("error");
            $("qualCard").classList.add("hidden");
            showError(noRoom);
            return;
          }
          Sfx.play("select");
          markChosen(li);
          mode = "audio";
          audioFormat = a[1];
          bitrate = a[0] === "0" ? "192" : a[0];
          quality = "0";
          pickedFormat = "";
          rememberAudio(a[0] === "0" ? "m4a" : a[0] + "mp3");
          savePrefs();
          $("qualCard").classList.add("hidden");
          beginDownload(formatUrl || ($("url").value || "").trim());
        };
        box.appendChild(li);
      });
    paintMore();
  }

  /** The tap frame: the only row that ever gets the yellow border. */
  function markChosen(li) {
    [].forEach.call(li.parentNode.querySelectorAll(".qual-row"), function (r) {
      r.classList.remove("chosen");
    });
    li.classList.add("chosen");
  }

  /** A link that carries a playlist id offers the whole-playlist option on its own. */
  /** One line that says what the download will do, without opening the options.
   *  This used to paint an id that does not exist, so every handler that called it
   *  updated nothing and the line went stale. There is one painter now. */
  function paintSummary() {
    paintExtras();
  }

  var optTab = "download";

  /** One line that says what is switched on inside "More options". */
  function paintExtras() {
    var el = $("extrasSummary");
    if (!el) return;
    var parts = [];
    if (playlist) {
      var pa = ($("plFrom").value || "").trim();
      var pb = ($("plTo").value || "").trim();
      parts.push(pa || pb ? "playlist " + (pa || "1") + "-" + (pb || "end") : "whole playlist");
    }
    if ($("trimChip") && $("trimChip").classList.contains("active")) {
      var a = parseClock($("trimFrom").value);
      var b = parseClock($("trimTo").value);
      if (a !== null || b !== null) {
        parts.push("cut " + (a !== null ? clockText(a) : "0:00") + "-" + (b !== null ? clockText(b) : "end"));
      }
    }
    if (mode === "video" && subsOn()) parts.push(subName(subsLang()).toLowerCase() + " subs");
    if (mode === "video" && sponsorOn()) parts.push("no sponsor parts");
    if (wifiOnly) parts.push("Wi-Fi only");
    var name = (($("nameTpl") && $("nameTpl").value) || "").trim();
    if (name) parts.push("own file name");
    if (!parts.length) { el.classList.add("hidden"); el.textContent = ""; return; }
    el.classList.remove("hidden");
    el.textContent = parts.join(" \u00b7 ");
  }

  /** Only the blocks of the chosen tab show, so the panel stays short. */
  function paintOptTab(tab) {
    optTab = tab || "download";
    var box = $("optTabs");
    if (box) {
      [].forEach.call(box.querySelectorAll(".chip"), function (c) {
        c.classList.toggle("active", c.getAttribute("data-tab") === optTab);
      });
    }
    [].forEach.call(document.querySelectorAll("#advPanel .opt-part[data-tab], #advPanel .adv-block[data-tab]"), function (el) {
      var show = el.getAttribute("data-tab") === optTab;
      el.classList.toggle("hidden", !show);
      el.classList.remove("tab-in");
      if (show) {
        void el.offsetWidth;
        el.classList.add("tab-in");
      }
    });
  }

  function setOptions(open) {
    var panel = $("advPanel");
    var btn = $("optionsToggle");
    if (!panel || !btn) return;
    panel.classList.toggle("hidden", !open);
    btn.setAttribute("aria-expanded", open ? "true" : "false");
    btn.querySelector(".opt-caret").textContent = open ? "\u2212" : "+";
    syncRecent();
  }

  /** The recent strip is a preview of the library, so it steps aside while the library or the
      options are open - the same three names must never be on screen twice. */
  function syncRecent() {
    var box = $("homeRecent");
    if (!box) return;
    var lib = $("libPanel"), opt = $("advPanel");
    var covered = (lib && !lib.classList.contains("hidden")) || (opt && !opt.classList.contains("hidden"));
    if (covered) box.classList.add("hidden");
    else paintRecent();
  }

  /** "From / to" only matters when the whole playlist is selected. */
  function paintRange() {
    var row = $("rangeRow");
    if (row) row.classList.toggle("hidden", !playlist);
  }

  function loadRange() {
    try {
      var r = JSON.parse(AK.playlistRange() || "{}");
      if (r.start) $("plFrom").value = r.start;
      if (r.end) $("plTo").value = r.end;
    } catch (e) {}
  }

  function saveRange() {
    var a = parseInt($("plFrom").value, 10);
    var b = parseInt($("plTo").value, 10);
    var bad = rangeProblem();
    if (bad) { AK.toast(bad); return; }
    try { AK.setPlaylistRange(isNaN(a) ? 0 : a, isNaN(b) ? 0 : b); } catch (e) {}
  }

  /** "1:30" or "90" -> 90 seconds. */
  /**
   * Trim fields take a decimal keyboard, so the separator is a dot: "0.10" is 0:10,
   * "1.30" is 1:30. A colon still works if it is pasted, and a bare number is seconds.
   */
  function parseClock(text) {
    var t = String(text || "").trim();
    if (!t) return null;
    var m = t.match(/^(\d{1,3})[.:](\d{1,2})$/);
    if (m) {
      var mm = parseInt(m[1], 10);
      var ss = parseInt(m[2], 10);
      if (ss > 59) return null;
      return mm * 60 + ss;
    }
    if (/^\d{1,5}$/.test(t)) return parseInt(t, 10);
    return null;
  }

  function toSeconds(text) {
    var v = parseClock(text);
    return v === null ? 0 : Math.max(0, v);
  }

  function clockText(sec) {
    var m = Math.floor(sec / 60);
    var s = sec % 60;
    return m + ":" + ("0" + s).slice(-2);
  }

  function clockWords(sec) {
    var m = Math.floor(sec / 60);
    var s = sec % 60;
    var parts = [];
    if (m) parts.push(m + (m === 1 ? " min" : " min"));
    if (s) parts.push(s + (s === 1 ? " second" : " seconds"));
    if (!parts.length) return "0 seconds";
    return parts.join(" ");
  }

  var cutStart = null;
  var cutEnd = null;

  function fmtDot(sec) {
    var m = Math.floor(sec / 60);
    var s = Math.floor(sec % 60);
    return m + "." + ("0" + s).slice(-2);
  }

  function openCut() {
    var url = ($("url").value || "").trim();
    if (!url) { AK.toast("Paste a link first"); return; }
    cutStart = null;
    cutEnd = null;
    $("cutSheet").classList.remove("hidden");
    $("cutEmpty").classList.remove("hidden");
    $("cutEmpty").textContent = "Loading the video…";
    $("cutRead").textContent = "Set the start and the end from where the video is.";
    $("cutTime").textContent = "0:00";
    $("cutTotal").textContent = "--:--";
    var v = $("cutVideo");
    v.removeAttribute("src");
    try { AK.stream(url, pickedFormat || ""); } catch (e) { cutFailed("No preview here. Type the times instead."); }
  }

  function cutFailed(msg) {
    $("cutEmpty").classList.remove("hidden");
    $("cutEmpty").textContent = msg;
  }

  function closeCut() {
    $("cutSheet").classList.add("hidden");
    var v = $("cutVideo");
    try { v.pause(); } catch (e) {}
    v.removeAttribute("src");
  }

  function cutPaint() {
    var v = $("cutVideo");
    var t = v.currentTime || 0;
    $("cutTime").textContent = clockText(Math.floor(t));
    var bits = [];
    if (cutStart !== null) bits.push("start " + clockText(cutStart));
    if (cutEnd !== null) bits.push("end " + clockText(cutEnd));
    $("cutRead").textContent = bits.length ? bits.join("  ·  ") : "Set the start and the end from where the video is.";
  }

  /** A live line under the fields: what was typed, in plain words. */
  function paintTrimRead() {
    var el = $("trimRead");
    if (!el) return;
    if (!trimOn()) { el.classList.add("hidden"); return; }
    var a = parseClock($("trimFrom").value);
    var b = parseClock($("trimTo").value);
    var bits = [];
    if (a !== null) bits.push(clockText(a) + " (" + clockWords(a) + ")");
    if (b !== null) bits.push(clockText(b) + " (" + clockWords(b) + ")");
    if (!bits.length) {
      el.textContent = "Type 0.10 for 0:10, or 90 for 1:30";
      el.classList.remove("bad");
    } else if (a !== null && b !== null && b <= a) {
      el.textContent = "The end has to be after the start";
      el.classList.add("bad");
    } else {
      el.textContent = bits.join("  to  ");
      el.classList.remove("bad");
    }
    el.classList.remove("hidden");
    paintSummary();
  }

  var subTracks = [];   // tracks the last probed link offered
  var lastThumb = "";   // the thumbnail of the link being read

  function sponsorOn() {
    var c = $("sponsorChip");
    return !!(c && c.classList.contains("active"));
  }

  function paintSponsor() {
    var on = false;
    try { on = !!AK.sponsorBlock(); } catch (e) { on = false; }
    var c = $("sponsorChip");
    if (c) c.classList.toggle("active", on);
  }

  function subsLang() {
    try { return AK.subsLang() || ""; } catch (e) { return ""; }
  }

  function subsOn() {
    return subsLang() !== "";
  }

  var SUB_NAMES = {
    ar: "Arabic", en: "English", fr: "French", de: "German", es: "Spanish", tr: "Turkish",
    ru: "Russian", hi: "Hindi", ur: "Urdu", id: "Indonesian", it: "Italian", pt: "Portuguese",
    ja: "Japanese", ko: "Korean", zh: "Chinese", fa: "Persian", nl: "Dutch", pl: "Polish"
  };

  function subName(code) {
    var base = String(code || "").split("-")[0].toLowerCase();
    var name = SUB_NAMES[base] || base.toUpperCase();
    return name;
  }

  /** Off, then every track the link offers with Arabic first. */
  function paintSubs() {
    var box = $("subsChips");
    if (!box) return;
    var on = subsLang();
    var codes = [];
    (subTracks || []).forEach(function (t) {
      var c = t && t.code;
      if (c && codes.indexOf(c) < 0) codes.push(c);
    });
    if (codes.indexOf("ar") < 0) codes.unshift("ar");
    codes = codes.slice(0, 10);
    var html = '<button class="chip' + (on ? "" : " active") + '" data-sub="">Off</button>';
    codes.forEach(function (c) {
      var t = null;
      (subTracks || []).forEach(function (x) { if (x.code === c) t = x; });
      var label = subName(c) + (t && t.auto ? " (auto)" : "");
      // the code comes from the engine: keep it to the shape of a language tag before it goes into markup
      var safe = String(c).replace(/[^A-Za-z0-9_-]/g, "");
      html += '<button class="chip' + (c === on ? " active" : "") + '" data-sub="' + safe + '">' + label + '</button>';
    });
    box.innerHTML = html;
    var hint = $("subsHint");
    if (hint) {
      if (!subTracks || !subTracks.length) hint.textContent = "Saves a .srt file.";
      else hint.textContent = "This link offers " + subTracks.length + " subtitle track" + (subTracks.length === 1 ? "" : "s") + ".";
    }
  }

  function trimOn() {
    return $("trimChip").classList.contains("active");
  }

  function paintTrimRow() {
    var on = trimOn();
    $("trimRow").classList.toggle("hidden", !on);
    if ($("trimPick")) $("trimPick").classList.toggle("hidden", !on);
    paintTrimRead();
    if (!on) {
      $("trimFrom").value = "";
      $("trimTo").value = "";
      try { AK.setTrimRange(0, 0); } catch (e) {}
    }
  }

  function saveTrim() {
    if (!trimOn()) return;
    var a = toSeconds($("trimFrom").value);
    var b = toSeconds($("trimTo").value);
    if (b > 0 && a > 0 && b <= a) {
      AK.toast("The end has to be after the start");
      return;
    }
    try { AK.setTrimRange(a, b); } catch (e) {}
    AK.toast("Saving just this part");
  }

  function loadTrimAndName() {
    try {
      var t = JSON.parse(AK.trimRange() || "{}");
      if (t.start || t.end) {
        $("trimChip").classList.add("active");
        if (t.start) $("trimFrom").value = t.start;
        if (t.end) $("trimTo").value = t.end;
      }
    } catch (e) {}
    try {
      var n = AK.nameTemplate();
      if (n) $("nameTpl").value = n;
    } catch (e) {}
  }

  /** Shows what the name template turns into, using a sample video. */
  function paintNamePreview() {
    var el = $("namePreview");
    if (!el) return;
    el.dir = "auto"; // an Arabic name lays itself out right-to-left
    var tpl = ($("nameTpl").value || "").trim();
    var sample = {
      title: "Rick Astley - Never Gonna Give You Up",
      uploader: "Rick Astley",
      id: "dQw4w9WgXcQ",
      ext: "mp4",
      resolution: "1080p",
      playlist_index: "01",
      playlist_title: "Best of 1987",
      upload_date: "19871027",
      duration: "213"
    };
    var name = tpl || "%(title)s [%(id)s].%(ext)s";
    // The engine cleans the template before it is used (Engine.buildRequest): ".." goes and a
    // leading slash goes, or a plain name without placeholders keeps no slashes at all. The
    // preview used to promise "../../name" while the file landed somewhere else.
    if (name.indexOf("%(") !== -1) {
      name = name.replace(/\.\./g, "").replace(/^[\/\\]+/, "").slice(0, 160);
    } else {
      name = name.replace(/\//g, "-").slice(0, 120);
    }
    name = name.replace(/%\(([a-zA-Z0-9_]+)\)([.#0-9]*)([sSdDBb])/g, function (m, key, fmt, conv) {
      var v = sample[key];
      if (v === undefined) return m;
      return String(v).slice(0, 60);
    });
    name = name.replace(/\s+/g, " ").trim();
    el.textContent = "Saved as: " + (name || "the default name");
  }

  /** Picks up an update download that is already running or finished. */
  function paintUpdateState() {
    var st;
    try { st = JSON.parse(AK.updateState()); } catch (e) { return; }
    var card = $("updateCard");
    if (!card || !st || st.state === "idle") return;
    if (st.version) {
      $("updateVer").textContent = "v" + st.version;
      card.dataset.version = st.version;
    }
    // the note under the card must not keep an old failure while a new attempt is running
    var UPDATE_NOTE = "A newer version is on GitHub. Install it whenever you like.";
    if (st.state === "downloading") {
      card.classList.remove("hidden");
      if ($("updateNote")) $("updateNote").textContent = UPDATE_NOTE;
      $("updateBar").classList.remove("hidden");
      var pct = typeof st.progress === "number" && st.progress >= 0 ? st.progress : 0;
      $("updateFill").style.width = pct + "%";
      $("updateGo").disabled = true;
      $("updateGo").textContent = st.progress >= 0 ? pct + "%" : "Downloading";
      card.dataset.ready = "0";
    } else if (st.state === "ready") {
      card.classList.remove("hidden");
      if ($("updateNote")) $("updateNote").textContent = UPDATE_NOTE;
      card.dataset.ready = "1";
      $("updateBar").classList.remove("hidden");
      $("updateFill").style.width = "100%";
      $("updateGo").disabled = false;
      $("updateGo").textContent = "INSTALL";
    } else if (st.state === "error") {
      card.classList.remove("hidden");
      card.dataset.ready = "0";
      $("updateBar").classList.add("hidden");
      $("updateGo").disabled = false;
      $("updateGo").textContent = "Update";
      $("updateNote").textContent = st.msg || "The update download failed. Use the release page.";
    }
  }

  var SITE_NAMES = {
    "youtube.com": "YouTube", "tiktok.com": "TikTok", "instagram.com": "Instagram",
    "facebook.com": "Facebook", "twitter.com": "X", "pinterest.com": "Pinterest",
    "vimeo.com": "Vimeo", "soundcloud.com": "SoundCloud", "twitch.tv": "Twitch",
    "reddit.com": "Reddit", "dailymotion.com": "Dailymotion", "snapchat.com": "Snapchat",
    "threads.net": "Threads", "linkedin.com": "LinkedIn"
  };

  /** Says back which site the link is from, so he knows the app read it right. */
  function paintSite(link) {
    var el = $("siteBadge");
    if (!el) return;
    var host = hostOf(link || "");
    if (!host) { el.classList.add("hidden"); el.textContent = ""; return; }
    var label = SITE_NAMES[host] || host.replace(/\.[a-z.]+$/, "");
    var changed = el.textContent !== label;
    el.textContent = label;
    el.classList.remove("hidden");
    if (changed) {
      el.classList.remove("pop");
      void el.offsetWidth;
      el.classList.add("pop");
      setTimeout(function () { el.classList.remove("pop"); }, 220);
    }
  }

  /** A link reaching the box from anywhere (typed, pasted, shared, retried) goes through here,
   *  so whether it is a playlist is decided the same way every time. */
  function setLink(link) {
    var raw = String(link || "").trim();
    // A clipboard often holds a sentence around the link - or several links. Keep every link
    // and nothing else, so a pasted batch still becomes a queue.
    var all = raw.match(/https?:\/\/\S+/gi) || [];
    var clean = all.length
      ? all.map(function (u) { return u.replace(/[.,)\]]+$/, ""); }).join(" ")
      : raw;
    $("url").value = clean;
    detectPlaylist(all.length ? all[0] : clean);
    paintSite(clean);
    return clean;
  }

  function detectPlaylist(link) {
    var box = $("plChips");
    if (!box) return;
    var isPl = /[?&]list=/.test(link || "");
    [].forEach.call(box.querySelectorAll(".chip"), function (c) {
      var on = (c.getAttribute("data-pl") === "1") === isPl;
      c.classList.toggle("active", on);
    });
    playlist = isPl;
  }

  /* ---------------- playful feedback ---------------- */
  function confetti(host) {
    if (!host) return;
    var colors = ["#FFD23F", "#3DDC84", "#FF6B4A", "#4DA3FF"];
    for (var i = 0; i < 18; i++) {
      var bit = document.createElement("span");
      bit.className = "confetti";
      /* the bits live in the empty band to the right of the DONE badge, never over the name */
      bit.style.left = (30 + Math.random() * 62) + "%";
      bit.style.background = colors[i % colors.length];
      bit.style.animationDelay = (Math.random() * 0.18).toFixed(2) + "s";
      bit.style.setProperty("--dx", ((Math.random() - 0.5) * 90).toFixed(0) + "px");
      host.appendChild(bit);
    }
    setTimeout(function () {
      [].forEach.call(host.querySelectorAll(".confetti"), function (c) { c.remove(); });
    }, 1400);
  }

  function shake(el) {
    if (!el) return;
    el.classList.remove("shake");
    void el.offsetWidth;
    el.classList.add("shake");
    setTimeout(function () { el.classList.remove("shake"); }, 450);
  }

  /* ---------------- accounts ---------------- */
  var ACC = [
    { svc: "instagram", dot: "dotIg", state: "stIg", btn: "igLogin" },
    { svc: "youtube", dot: "dotYt", state: "stYt", btn: "ytLogin" }
  ];

  function paintAccounts(data) {
    ACC.forEach(function (a) {
      var on = !!data[a.svc];
      var dot = $(a.dot), st = $(a.state), btn = $(a.btn);
      if (dot) dot.className = on ? "dot on" : "dot";
      if (st) st.textContent = on ? "Signed in" : "Not signed in";
      if (btn) {
        btn.textContent = on ? "Sign out" : "Sign in";
        btn.onclick = on
          ? function () { AK.clearCookies(); setTimeout(refreshAccounts, 400); }
          : function () { AK.login(a.svc); };
      }
    });
  }

  function refreshAccounts() {
    var data = {};
    try { data = JSON.parse(AK.accounts() || "{}"); } catch (e) { data = {}; }
    paintAccounts(data);
  }

  /** A screen change: a pixel curtain sweeps over, the swap happens under it. */
  /**
   * A screen change. This used to drop a full-viewport striped curtain over everything and swap
   * the cards underneath it. With steps(5) the curtain never covered cleanly: for most of the run
   * it was a dark block over the whole screen (the black flash), and on the frame where it sat at
   * 80% the strip still showing was the yellow bar at 100% (the yellow flash). Nothing on this app
   * paints the whole screen; the card that lands already has its own stepped entrance.
   */
  function sweep(then) {
    then();
  }

  /** One download is the normal case; several at once share the same card. */
  function liveList() {
    var ids = Object.keys(liveJobs);
    return ids.map(function (k) { return liveJobs[k]; });
  }

  function paintLive() {
    var list = liveList();
    if (!list.length) {
      $("progJobs").classList.add("hidden");
      $("progJobs").innerHTML = "";
      if ($("cancelBtn")) $("cancelBtn").textContent = "Cancel";
      return;
    }
    if (list.length === 1) {
      $("progJobs").classList.add("hidden");
      $("progJobs").innerHTML = "";
      $("progTitle").textContent = list[0].title || "Downloading";
      if ($("cancelBtn")) $("cancelBtn").textContent = "Cancel";
      return;
    }
    var total = 0;
    list.forEach(function (j) { total += j.pct || 0; });
    var avg = total / list.length;
    // no count in the title: the rows below already say how many there are
    $("progTitle").textContent = "DOWNLOADING";
    // AK.cancel() stops every job, so with several running the key says what it does
    if ($("cancelBtn")) $("cancelBtn").textContent = "Stop all";
    $("barFill").style.width = avg.toFixed(1) + "%";
    $("progPct").textContent = Math.floor(avg) + "%";
    var box = $("progJobs");
    box.innerHTML = "";
    Object.keys(liveJobs).forEach(function (id) {
      var j = liveJobs[id];
      var row = document.createElement("div");
      row.className = "prog-job";
      var n = document.createElement("span");
      n.className = "pj-name";
      n.textContent = j.title || "Download";
      var pc = document.createElement("span");
      pc.className = "pj-pct";
      pc.textContent = (j.speed ? sizeText(j.speed) + "/s · " : "") + Math.floor(j.pct || 0) + "%";
      var x = document.createElement("button");
      x.className = "pj-x";
      x.type = "button";
      x.setAttribute("aria-label", "Cancel this download");
      x.textContent = "×";
      x.onclick = function () {
        Sfx.play("tap");
        try { AK.cancelJob(id); } catch (err) {}
        dropJob(id);
      };
      row.appendChild(n);
      row.appendChild(pc);
      row.appendChild(x);
      box.appendChild(row);
    });
    box.classList.remove("hidden");
  }

  function dropJob(id) {
    if (id && liveJobs[id]) delete liveJobs[id];
    paintLive();
    return Object.keys(liveJobs).length;
  }

  /* ---------------- bridge events ---------------- */
  window.AKUI = {
    event: function (raw) {
      var e;
      try { e = JSON.parse(raw); } catch (err) { return; }
      switch (e.kind) {
        case "job": {
          var jd = e.data || {};
          var jid = jd.jobId || e.jobId;
          if (jid) liveJobs[jid] = { title: jd.title || e.title || "Download", pct: 0, state: "running" };
          sweep(function () {
            $("doneCard").classList.add("hidden");
            clearError();
            $("progCard").classList.remove("hidden");
    mood("work");
            setBusy(true);
          });
          paintLive();
          break;
        }
        case "jobs": {
          var arr = (e.data && e.data.jobs) || [];
          var next = {};
          arr.forEach(function (j) { if (j.jobId) next[j.jobId] = { title: j.title || "Download", pct: j.pct || 0, state: j.state || "running" }; });
          liveJobs = next;
          paintLive();
          if (!arr.length) $("progCard").classList.add("hidden");
          break;
        }
        case "log":
          logLine(e.msg || "");
          break;
        case "progress":
          // A download resumed after a kill or reboot shows up here with no tap behind it.
          if ($("progCard").classList.contains("hidden")) {
            $("doneCard").classList.add("hidden");
            clearError();
            $("progCard").classList.remove("hidden");
            setBusy(true);
            AK.toast("Picking the download back up");
          }
          var pj = e.jobId ? liveJobs[e.jobId] : null;
          if (pj) {
            if (typeof e.progress === "number") pj.pct = Math.max(0, Math.min(100, e.progress));
            if (e.title) pj.title = e.title;
            if (e.data && typeof e.data.speed === "number") pj.speed = e.data.speed;
          }
          if (typeof e.progress === "number" && (!pj || Object.keys(liveJobs).length === 1)) {
            var p = Math.max(0, Math.min(100, e.progress));
            $("barFill").style.width = p.toFixed(1) + "%";
            // the tick is a step of the number itself: re-running it on every progress event made
            // the percentage shiver while the number on screen had not changed
            var whole = Math.floor(p);
            if (whole !== window._akPct) {
              window._akPct = whole;
              $("progPct").textContent = whole + "%";
              $("progPct").classList.remove("tick");
              void $("progPct").offsetWidth;
              $("progPct").classList.add("tick");
            }
            // in a queue the running row carries the number, so the list itself says how far in he is
            var qRun = document.querySelector("#queueList .q-item.q-run");
            if (qRun) {
              var qt = qRun.querySelector(".q-state");
              if (qt) qt.textContent = "running " + whole + "%";
            }
            // a blip at each quarter of the file, like a game loading bar
            var mark = Math.floor(p / 25);
            if (mark > (window._akMark || 0) && mark < 4) { window._akMark = mark; Sfx.play("milestone"); }
            if (p < 3) window._akMark = 0;
          }
          var speed = e.data && typeof e.data.speed === "number" ? e.data.speed : 0;
          var etaTxt = typeof e.eta === "number" && e.eta > 0
            ? "ETA " + Math.floor(e.eta / 60) + ":" + ("0" + (e.eta % 60)).slice(-2)
            : "";
          // with several downloads running, one ETA would be a lie
          if (Object.keys(liveJobs).length <= 1 && (speed > 0 || etaTxt)) {
            $("progEta").textContent = (speed > 0 ? sizeText(speed) + "/s" : "") +
              (speed > 0 && etaTxt ? " · " : "") + etaTxt;
          } else if (Object.keys(liveJobs).length > 1) {
            $("progEta").textContent = "";
          }
          if (e.msg) logLine(e.msg);
          paintLive();
          break;
        case "sites": {
          var list = (e.data && e.data.sites) || [];
          sites = list;
          paintSites();
          AK.toast(list.length + " sites read from the engine");
          break;
        }
        case "sites_error": {
          $("sitesCount").textContent = "-";
          AK.toast(e.msg || "Could not read the site list");
          break;
        }
        case "update": {
          var u = e.data || {};
          var skipped = "";
          try { skipped = AK.skippedUpdate() || ""; } catch (err) {}
          if (!u.version || u.version === skipped) break;
          $("updateVer").textContent = "v" + u.version;
          // the size comes with the release, and it is the one thing worth knowing before a
          // download on mobile data
          var sz = u.size ? sizeText(u.size) : "";
          $("updateNote").textContent = "You have v" + (u.installed || "?") + "." +
            (sz ? " The new one is " + sz + "." : "") + " Install it whenever you like.";
          $("updateCard").classList.remove("hidden");
          $("updateCard").dataset.version = u.version;
          $("updateCard").dataset.url = u.url || "";
          break;
        }
        case "update_progress": {
          $("updateBar").classList.remove("hidden");
          var pct = typeof e.progress === "number" && e.progress >= 0 ? e.progress : 0;
          $("updateFill").style.width = pct + "%";
          $("updateGo").disabled = true;
          $("updateGo").textContent = e.progress >= 0 ? pct + "%" : "Downloading";
          break;
        }
        case "update_downloaded": {
          $("updateCard").classList.remove("hidden");
          $("updateCard").dataset.ready = "1";
          $("updateBar").classList.remove("hidden");
          $("updateFill").style.width = "100%";
          $("updateGo").disabled = false;
          $("updateGo").textContent = "INSTALL";
          // the card used to keep saying "install it whenever you like" with no word that the
          // file was already on the phone
          if ($("updateNote")) {
            $("updateNote").textContent = "The new version is downloaded and ready.";
          }
          AK.toast(e.msg || "Update downloaded");
          break;
        }
        case "update_check": {
          // the engine's own words for this are internal ("System downloader: ... - fetching again").
          // They used to replace the card's note, wiping the size line and showing jargon.
          if (e.msg) AK.toast("Fetching the update again");
          break;
        }
        case "update_ready": {
          $("updateGo").textContent = "Opening installer";
          AK.toast(e.msg || "Opening the installer");
          break;
        }
        case "update_error": {
          $("updateGo").disabled = false;
          $("updateGo").textContent = "Update";
          $("updateBar").classList.add("hidden");
          if ($("updateNote")) $("updateNote").textContent = e.msg || "The update download failed. Use the release page.";
          AK.toast(e.msg || "Could not update");
          break;
        }
        case "queue": {
          var qd = e.data || {};
          $("queueCard").classList.remove("hidden");
          queueState(qd.index || 0, qd.state || "waiting", e.msg || "");
          if (e.msg && qd.state === "running") $("queueCard").scrollIntoView({ block: "nearest" });
          break;
        }
        case "queue_done": {
          var qdone = e.data || {};
          setBusy(false);
          var qStop = $("queueStop");
          if (qStop) qStop.classList.add("hidden");
          if (qdone.canceled) {
            AK.toast(e.msg || "Queue stopped");
          } else {
            AK.toast("Queue finished: " + (e.msg || ""));
          }
          break;
        }
        case "stream": {
          var su = (e.data && e.data.url) || "";
          if (su) {
            var vv = $("cutVideo");
            vv.src = su;
            $("cutEmpty").classList.add("hidden");
            vv.onloadedmetadata = function () {
              $("cutTotal").textContent = clockText(Math.floor(vv.duration || 0));
              $("cutSeek").max = String(Math.max(1, Math.floor(vv.duration || 0)));
            };
            vv.ontimeupdate = function () {
              $("cutSeek").value = String(Math.floor(vv.currentTime || 0));
              cutPaint();
            };
            vv.onerror = function () { cutFailed("This format cannot preview here. Type the times instead."); };
          }
          break;
        }
        case "stream_error": {
          cutFailed(e.msg || "No preview here. Type the times instead.");
          break;
        }
        case "mp3_start": {
          if (mp3Row) { mp3Row.classList.remove("hidden"); mp3Row.textContent = "Converting to MP3\u2026"; }
          break;
        }
        case "mp3_progress": {
          if (mp3Row) {
            var mp = Math.round(e.progress || 0);
            mp3Row.textContent = "Converting to MP3\u2026 " + mp + "%";
          }
          break;
        }
        case "mp3_done": {
          if (mp3Row) { mp3Row.classList.remove("hidden"); mp3Row.textContent = "Saved " + ((e.data && e.data.name) || "the MP3"); }
          Sfx.play("done");
          AK.toast("MP3 saved: " + ((e.data && e.data.name) || ""));
          renderFiles();
          mp3Row = null;
          break;
        }
        case "mp3_error": {
          if (mp3Row) { mp3Row.classList.remove("hidden"); mp3Row.classList.add("bad"); mp3Row.textContent = e.msg || "Could not make the MP3. Your file still plays."; }
          Sfx.play("error");
          AK.toast(e.msg || "Could not convert that file");
          mp3Row = null;
          break;
        }
        case "formats": {
          var list = (e.data && e.data.formats) || [];
          subTracks = (e.data && e.data.subs) || [];
          lastThumb = (e.data && e.data.thumbnail) || "";
          paintSubs();
          thinList = !!(e.data && e.data.thin);
          sweep(function () { renderFormats(list, e.msg || "", (e.data && e.data.duration) || 0); });
          break;
        }
        case "formats_error": {
          $("qualCard").classList.add("hidden");
          if (e.data && e.data.raw) logLine(e.data.raw);
          showError(e.msg || "Could not read the link", (e.data && e.data.raw) || "");
          Sfx.play("error");
          shake($("errCard"));
          break;
        }
        case "done":
          /* no full-screen flash: nothing on this app paints the whole screen */
          var stillLive = dropJob(e.jobId);
          downloadCount++;
          bumpStreak();
          savePrefs();
          paintCount();
          paintTrim(e.data);
          // some items failed but others were saved: say so on the card, not only in the log
          var partial = !!(e.data && e.data.partial);
          // a cut that did not happen is not a failure: the file is saved, just not cut, and the card
          // used to say TRIMMED anyway because the settings still held the range
          var cutFailed = !!(e.data && e.data.cutFailed);
          var note = partial ? ("Some items did not come down. " + ((e.data && e.data.why) || ""))
            : (cutFailed ? "The cut did not work, so the whole file was saved." : "");
          if ($("donePartial")) {
            $("donePartial").textContent = note;
            $("donePartial").classList.toggle("hidden", !note);
          }
          // the badge is what he glances at: a batch that lost items cannot still say DONE in green
          if ($("doneBadge")) {
            $("doneBadge").textContent = partial ? "PARTIAL" : "DONE";
            $("doneBadge").classList.toggle("partial", partial);
          }
          paintRecent();
          Sfx.play("done");
          confetti($("doneCard"));
          lastDone = e.data || null;
          // the phone keeps the source link of every saved file: offer it again when it is known
          var again = $("doneAgain");
          if (again) {
            var src = "";
            try { src = AK.sourceOf((lastDone && lastDone.name) || "") || ""; } catch (err) { src = ""; }
            again.dataset.src = src;
            again.classList.toggle("hidden", !src);
            $("doneCard").classList.toggle("four", !!src);
          }
          $("barFill").style.width = "100%";
          $("progPct").textContent = "100%";
          if (!stillLive) {
            sweep(function () {
              $("progCard").classList.add("hidden");
              $("doneCard").classList.remove("hidden");
    mood("done");
            });
          }
          // A name that was cleared from the list earlier must come back when that file lands again:
          // otherwise the download finishes and the library keeps hiding it.
          var fresh = [];
          if (e.data && e.data.files && e.data.files.length) {
            e.data.files.forEach(function (f) { if (f && f.name) fresh.push(f.name); });
          } else if (e.data && e.data.name) {
            fresh.push(e.data.name);
          }
          if (fresh.length) {
            var before = hidden.length;
            hidden = hidden.filter(function (n) { return fresh.indexOf(n) === -1; });
            if (hidden.length !== before) savePrefs();
          }
          var multi = e.data && e.data.files && e.data.files.length > 1 ? e.data.files.length + " files saved" : "";
          // "3 files saved" with one file's size beside it is a number that does not match the words,
          // so a playlist sums what actually landed
          var doneBytes = e.data && e.data.size ? e.data.size : 0;
          if (e.data && e.data.files && e.data.files.length > 1) {
            doneBytes = e.data.files.reduce(function (n, f) { return n + (f && f.size ? f.size : 0); }, 0);
          }
          var sizeTxt = doneBytes ? sizeText(doneBytes) : "";
          // one file can be opened; three cannot, so the card does not offer it.
          // A video plays, exactly as the same file does from the library - the card used
          // to hand a finished video to whatever app the system picked, while the library
          // row played it, so the same tap did two different things.
          var ob = $("openBtn");
          if (ob) {
            var dname = (e.data && e.data.name) || "";
            var dkind = kindOf(dname);
            ob.textContent = (dkind === "video" || dkind === "audio") ? "Play" : "Open";
            ob.classList.toggle("hidden", !!(e.data && e.data.files && e.data.files.length > 1));
          }
          var doneLabel = multi || e.msg || (lastDone && lastDone.name) || "Done";
          if ($("doneName")) {
            $("doneName").dir = "auto";
            typeOut($("doneName"), doneLabel, 26);
          }
          if ($("doneType")) $("doneType").textContent = multi ? "" : kindTag(doneLabel);
          var dsz = $("doneSize");
          if (dsz) dsz.textContent = sizeTxt;
          renderFiles();
          break;
        case "notice": {
          // something the app wants him to know, never something it starts on its own
          if (e.msg) AK.toast(e.msg);
          break;
        }
        case "canceled": {
          // he stopped it: no red card, no error sound, no retry prompt
          if (!dropJob(e.jobId)) { $("progCard").classList.add("hidden"); setBusy(false); }
          clearError();
          AK.toast("Stopped");
          break;
        }
        case "error":
          if (!dropJob(e.jobId)) $("progCard").classList.add("hidden");
          showError(e.msg || "Download failed", (e.data && e.data.raw) || "");
          Sfx.play("error");
          shake($("errCard"));
          if (e.data && e.data.raw) logLine(e.data.raw);
          break;
        case "login":
          logLine(e.msg || "");
          AK.toast(e.msg || "Sign-in finished");
          setTimeout(refreshAccounts, 300);
          break;
        case "engine_step":
          if (!engRunning) engStart();
          if (e.msg) $("engState").textContent = e.msg;
          break;
        case "engine_error":
          engStop(e.msg || "Could not update the engine", false);
          AK.toast(e.msg || "Could not update the engine");
          break;
        case "updated": {
          var ud = e.data || {};
          engineInfo();
          engStop(ud.changed ? "Updated to " + (ud.to || "?") : "Already up to date \u00b7 " + (ud.to || "?"), true);
          AK.toast(e.msg || "Engine updated");
          break;
        }
        case "idle":
          if (!Object.keys(liveJobs).length) { setBusy(false); $("progCard").classList.add("hidden"); }
          break;
      }
    },
    /** Opened from the "Saved" notice: the library, with that file in view. */
    openLibrary: function (name) {
      var lp = $("libPanel");
      if (lp) lp.classList.remove("hidden");
      renderFiles();
      setTimeout(function () {
        var rows = document.querySelectorAll("#files .file-row");
        var hit = null;
        for (var i = 0; i < rows.length; i++) {
          if (rows[i].dataset.name === name) { hit = rows[i]; break; }
        }
        if (!hit) return;
        hit.classList.add("fresh");
        try { hit.scrollIntoView({ block: "center", behavior: "auto" }); } catch (e) { hit.scrollIntoView(); }
        setTimeout(function () { hit.classList.remove("fresh"); }, 2400);
      }, 140);
    },
    incoming: function (link, auto, quiet) {
      var m = String(link || "").match(/https?:\/\/\S+/i);
      var clean = setLink(m ? m[0] : link);
      if (!auto) {
        if (!quiet) {
          AK.toast("Link pasted");
        } else {
          AK.toast("Link from clipboard");
          Sfx.play("tap");
        }
        detectPlaylist(clean);
        return;
      }
      var tries = 0;
      (function wait() {
        var st = {};
        try { st = JSON.parse(AK.status()); } catch (err) {}
        if (st.ready) {
          AK.toast("Shared link received");
          start();
        } else if (tries++ < 120) {
          setTimeout(wait, 500);
        } else {
          AK.toast("Engine is not ready, tap Download");
        }
      })();
    }
  };

  /* ---------------- wiring ---------------- */
  document.addEventListener("DOMContentLoaded", function () {
    respectSilent();

    paintRecent();
    // A download started from the share sheet keeps running while this screen is closed. Opening
    // the app used to show an idle home screen over a live download: ask the engine what is
    // running and put the progress card up before anything else.
    setTimeout(function () {
      var live = [];
      try { live = JSON.parse(AK.jobs() || "[]") || []; } catch (e) { live = []; }
      if (!live.length) { paintRecent(); return; }
      sweep(function () {
        $("doneCard").classList.add("hidden");
        clearError();
        $("progCard").classList.remove("hidden");
      });
      setBusy(true);
      window.AKUI.event(JSON.stringify({ kind: "jobs", data: { jobs: live } }));
      if (live.length === 1) {
        // the single-job card only carries the title, so the bar starts where the job actually is
        var one = live[0] || {};
        $("barFill").style.width = (one.pct || 0) + "%";
        $("progPct").textContent = Math.floor(one.pct || 0) + "%";
      }
    }, 80);
    $("pasteBtn").onclick = function () {
      var t = AK.paste();
      if (t) {
        setLink(t);
      } else {
        AK.toast("Clipboard is empty");
      }
    };

    $("modeChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      mode = b.getAttribute("data-mode");
      $("qualityWrap").classList.toggle("hidden", mode === "audio");
      if ($("sponsorWrap")) $("sponsorWrap").classList.toggle("hidden", mode === "audio");
      if ($("subsWrap")) $("subsWrap").classList.toggle("hidden", mode === "audio");
      $("audioWrap").classList.toggle("hidden", mode !== "audio");
      paintSummary();
      savePrefs();
    });

    $("qualityChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      quality = b.getAttribute("data-q");
      savePrefs();
    });

    $("fmtChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      audioFormat = b.getAttribute("data-fmt");
      $("bitrateWrap").classList.toggle("hidden", audioFormat === "m4a");
      savePrefs();
    });

    $("bitrateChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      bitrate = b.getAttribute("data-b");
      savePrefs();
    });

    $("plChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      playlist = b.getAttribute("data-pl") === "1";
      savePrefs();
    });

    $("url").addEventListener("input", function () {
      pickedFormat = "";
      detectPlaylist(this.value);
      paintSite(this.value);
    });

    $("qualClose").onclick = function () { $("qualCard").classList.add("hidden"); };
    // the picker list scrolls; keep the "more below" cue honest while it moves
    if ($("qualList")) $("qualList").addEventListener("scroll", paintMore, { passive: true });
    if ($("queueList")) $("queueList").addEventListener("scroll", paintQueueMore, { passive: true });
    window.addEventListener("resize", paintMore);

    // Sound is a state, not an action: it sits in a settings row (label left, on/off right,
    // whole row tappable) so it stops carrying the same weight as Refresh list and UPDATE ENGINE.
    function paintSound() {
      var el = $("soundState");
      if (el) el.textContent = Sfx.isMuted() ? "off" : "on";
      var row = $("soundRow");
      if (row) row.setAttribute("aria-pressed", Sfx.isMuted() ? "false" : "true");
    }
    paintSound();
    var sRow = $("soundRow");
    if (sRow) {
      var flipSound = function () {
        Sfx.setMuted(!Sfx.isMuted());
        savePrefs();
        paintSound();
        if (!Sfx.isMuted()) Sfx.play("select");
      };
      sRow.onclick = flipSound;
      sRow.onkeydown = function (ev) {
        if (ev.key === "Enter" || ev.key === " ") { ev.preventDefault(); flipSound(); }
      };
    }

    $("sortChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      [].forEach.call(this.querySelectorAll(".chip"), function (c) { c.classList.remove("active"); });
      b.classList.add("active");
      sortBy = b.getAttribute("data-sort");
      savePrefs();
      renderFiles();
    });

    // searching the library: the box only appears when there is something to search
    if ($("libSearch")) $("libSearch").addEventListener("input", function () {
      libQuery = this.value || "";
      // a search typed in Arabic reads right to left, so the box flips with the first letter he
      // types instead of pinning an Arabic query to the left edge of a left-to-right field
      this.style.direction = /^[\u0590-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]/.test(libQuery) ? "rtl" : "ltr";
      this.style.textAlign = this.style.direction === "rtl" ? "right" : "left";
      renderFiles();
    });
    if ($("libSearchClear")) $("libSearchClear").onclick = function () {
      Sfx.play("tap");
      libQuery = "";
      if ($("libSearch")) { $("libSearch").value = ""; $("libSearch").style.direction = "ltr"; $("libSearch").style.textAlign = "left"; }
      renderFiles();
      if ($("libSearch")) $("libSearch").focus();
    };


    document.addEventListener("click", function (ev) {
      if (ev.target.closest(".btn, .chip")) Sfx.play("tap");
    }, true);

    if ($("doneAgain")) $("doneAgain").onclick = function () {
      var src = this.dataset.src || "";
      if (!src) return;
      Sfx.play("start");
      setLink(src);
      pickedFormat = "";
      clearError();
      beginDownload(src);
    };

    $("go").onclick = start;
    $("cancelBtn").onclick = function () { Sfx.play("cancel"); AK.cancel(); };
    $("refreshFiles").onclick = renderFiles;
    // the folder button is gone: the files are one tap away in the library, and the header row
    // could not hold three actions next to the total at 320 without clipping the label

    var wc = $("wifiChip");
    if (wc) {
      wc.onclick = function () {
        wifiOnly = !wifiOnly;
        try { AK.setWifiOnly(wifiOnly); } catch (e) {}
        wc.classList.toggle("active", wifiOnly);
        paintSummary();
        Sfx.play("tap");
        AK.toast(wifiOnly ? "Queues start on Wi-Fi only" : "Queues can use mobile data");
      };
    }

    var plBox = $("plChips");
    if (plBox) {
      plBox.addEventListener("click", function () { setTimeout(function () { paintRange(); paintSummary(); }, 0); });
    }
    if ($("sponsorChip")) $("sponsorChip").onclick = function () {
      var on = !this.classList.contains("active");
      this.classList.toggle("active", on);
      try { AK.setSponsorBlock(on); } catch (e) {}
      paintSummary();
      Sfx.play("tap");
    };
    if ($("subsChips")) $("subsChips").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      var code = b.getAttribute("data-sub") || "";
      var now = code && code !== subsLang() ? code : "";
      try { AK.setSubsLang(now); } catch (e) {}
      paintSubs();
      paintSummary();
      Sfx.play("tap");
    });
    $("trimChip").onclick = function () {
      this.classList.toggle("active");
      paintTrimRow();
      paintSummary();
      Sfx.play("tap");
    };
    ["trimFrom", "trimTo"].forEach(function (id) {
      var el = $(id);
      if (!el) return;
      el.addEventListener("input", paintTrimRead);
      el.addEventListener("change", function () { saveTrim(); paintTrimRead(); });
    });
    var tpl = $("nameTpl");
    if (tpl) {
      // the one-line summary says "own file name" when a template is set, so it has to repaint too
      tpl.addEventListener("input", function () { paintNamePreview(); paintSummary(); });
      tpl.addEventListener("change", function () {
        try { AK.setNameTemplate(tpl.value.trim()); } catch (e) {}
        AK.toast(tpl.value.trim() ? "File name saved" : "Back to the default name");
      });
      paintNamePreview();
    }


    $("libLine").onclick = function () {
      Sfx.play("library");
      var panel = $("libPanel");
      if (!panel) return;
      var open = panel.classList.contains("hidden");
      panel.classList.toggle("hidden", !open);
      $("libLine").classList.toggle("open", open);
      Sfx.play("tap");
      if (open) renderFiles();
      syncRecent();
    };

    if ($("extrasToggle")) $("extrasToggle").onclick = function () {
      var panel = $("extrasPanel");
      var isHidden = panel.classList.toggle("hidden");
      this.setAttribute("aria-expanded", isHidden ? "false" : "true");
      var caret = this.querySelector(".opt-caret");
      if (caret) caret.textContent = isHidden ? "+" : "-";
      var sm = $("extrasSummary");
      if (sm) sm.classList.toggle("hidden", !isHidden);
      Sfx.play(isHidden ? "close" : "open");
    };
    if ($("optTabs")) $("optTabs").addEventListener("click", function (ev) {
      var b = ev.target.closest(".chip");
      if (!b) return;
      paintOptTab(b.getAttribute("data-tab"));
      Sfx.play("tab");
    });
    $("optionsToggle").onclick = function () {
      setOptions($("advPanel").classList.contains("hidden"));
      Sfx.play("tap");
      paintSummary();
    };


    ["plFrom", "plTo"].forEach(function (id) {
      var el = $(id);
      if (el) el.addEventListener("change", saveRange);
    });

    if ($("updatePage")) $("updatePage").onclick = function () {
      Sfx.play("select");
      try { AK.openReleasePage(); } catch (e) { AK.toast("Open github.com/abdulrahm3nkhalil/ak-grab/releases"); }
    };
    $("updateGo").onclick = function () {
      if ($("updateCard").dataset.ready === "1") {
        try { AK.installReady(); } catch (e) { AK.toast("Could not open the installer"); }
        return;
      }
      var url = $("updateCard").dataset.url || "";
      if (!url) return;
      $("updateGo").disabled = true;
      try { AK.installUpdate(url, $("updateCard").dataset.version || ""); }
      catch (e) { AK.toast("Could not start the update"); }
    };

    $("updateLater").onclick = function () {
      var v = $("updateCard").dataset.version || "";
      try { AK.skipUpdate(v); } catch (e) {}
      $("updateCard").classList.add("hidden");
      AK.toast("No problem, later");
    };

    $("queueStop").onclick = function () {
      try { AK.cancelQueue(); } catch (e) {}
      AK.toast("Stopping the queue");
    };

    if ($("queueRetryFailed")) {
      $("queueRetryFailed").onclick = function () {
        var urls = [];
        [].forEach.call(document.querySelectorAll("#queueList .q-item.q-bad"), function (r) {
          var u = r.getAttribute("data-url");
          if (u) urls.push(u);
        });
        if (!urls.length) return;
        Sfx.play("tap");
        AK.toast("Retrying the failed links");
        // the queue card is rebuilt around the retries, so the failed rows leave the list
        startQueue(urls);
      };
    }

    var shareBox = $("shareChips");
    if (shareBox) {
      shareBox.addEventListener("click", function (ev) {
        var b = ev.target.closest(".chip");
        if (!b) return;
        var on = b.getAttribute("data-panel") === "1";
        try { AK.setSharePanel(on); } catch (e) {}
        paintSharePanel();
        Sfx.play("tap");
        AK.toast(on ? "Shares open the panel" : "Shares open the full app");
      });
    }
    $("errCopy").onclick = function () {
      var text = "link: " + ($("url").value || "").trim() + "\ndetail: " + (lastErrRaw || "no detail") +
        "\n--- log ---\n" + ($("log").textContent || "");
      AK.copy(text);
      Sfx.play("copy");
      AK.toast("Link and log copied");
    };
    if ($("trimPick")) $("trimPick").onclick = openCut;
    if ($("cutClose")) $("cutClose").onclick = closeCut;
    if ($("cutSeek")) $("cutSeek").oninput = function () {
      var v = $("cutVideo");
      try { v.currentTime = parseInt(this.value, 10) || 0; } catch (e) {}
      cutPaint();
    };
    if ($("cutStart")) $("cutStart").onclick = function () {
      var v = $("cutVideo");
      cutStart = Math.floor(v.currentTime || 0);
      $("trimFrom").value = fmtDot(cutStart);
      cutPaint();
      Sfx.play("select");
    };
    if ($("cutEnd")) $("cutEnd").onclick = function () {
      var v = $("cutVideo");
      cutEnd = Math.floor(v.currentTime || 0);
      $("trimTo").value = fmtDot(cutEnd);
      cutPaint();
      Sfx.play("select");
    };
    if ($("cutDone")) $("cutDone").onclick = function () {
      closeCut();
      paintTrimRead();
      saveTrim();
      Sfx.play("tap");
    };
    $("errSignIn").onclick = function () {
      setOptions(true);
      // the accounts block only shows on its own tab, so the tab has to be chosen first -
      // ABOUT already did this and Sign in did not, so Sign in scrolled to a hidden block
      var accTab = document.querySelector('#optTabs .chip[data-tab="accounts"]');
      if (accTab) accTab.click();
      var acc = $("accountsBlock");
      if (acc) acc.scrollIntoView({ behavior: "smooth", block: "center" });
    };
    $("errRetry").onclick = start;
    /* ABOUT opens the app's own block: version, engine, developer. The engine update button
       lives inside it (UPDATE ENGINE), so nothing was lost by taking SYNC out of the header. */
    var aboutBtn = $("aboutBtn");
    if (aboutBtn) aboutBtn.onclick = function () {
      Sfx.play("tap");
      setOptions(true);
      var tab = document.querySelector('#optTabs .chip[data-tab="app"]');
      if (tab) tab.click();
      var ab = $("aboutBlock");
      if (ab) {
        ab.scrollIntoView({ behavior: "smooth", block: "center" });
        ab.classList.add("tab-in");
        setTimeout(function () { ab.classList.remove("tab-in"); }, 200);
      }
    };
    if ($("engUpdate")) $("engUpdate").onclick = function () {
      Sfx.play("tap");
      engStart();
      try { AK.updateEngine(); } catch (err) { engStop("Could not start the update", false); }
    };

    $("copyLog").onclick = function () {
      var text = $("log").textContent || "";
      if (!text) { AK.toast("Log is empty"); return; }
      AK.copy(text);
      Sfx.play("copy");
      AK.toast("Log copied");
    };

    $("logToggle").onclick = function () {
      var el = $("log");
      var hidden = el.classList.toggle("hidden");
      $("logArrow").textContent = hidden ? "+" : "-";
    };

    if ($("doneLib")) $("doneLib").onclick = function () {
      Sfx.play("tap");
      var batch = !!(lastDone && lastDone.files && lastDone.files.length > 1);
      var name = batch ? "" : ((lastDone && lastDone.name) || "");
      AKUI.openLibrary(name);
    };
    $("openBtn").onclick = function () {
      if (!lastDone || !lastDone.uri) return;
      var k = kindOf(lastDone.name || "");
      if (k === "video" || k === "audio") {
        try { AK.playFile(lastDone.uri, lastDone.name || ""); return; } catch (e) { /* fall back to open */ }
      }
      AK.openFile(lastDone.uri);
    };
    $("shareBtn").onclick = function () {
      if (!lastDone) return;
      var fs = lastDone.files || [];
      if (fs.length > 1) {
        var uris = [];
        fs.forEach(function (f) { if (f && f.uri) uris.push(f.uri); });
        if (uris.length && AK.shareFiles) {
          AK.shareFiles(JSON.stringify(uris), fs.length + " files");
          return;
        }
      }
      if (lastDone.uri) AK.shareFile(lastDone.uri, lastDone.name || "");
    };

    loadPrefs();
    paintAbout();
    paintUpdateState();
    document.addEventListener("visibilitychange", function () {
      if (!document.hidden) paintUpdateState();
    });
    setOptions(false);
    paintSummary();
    renderFiles();
    setTimeout(refreshAccounts, 600);

    var ss = $("sitesSearch");
    if (ss) ss.addEventListener("input", paintSites);
    var sr = $("sitesRefresh");
    if (sr) sr.onclick = function () { try { AK.refreshSites(); } catch (e) {} };
    loadSites();
    setTimeout(function () { try { AK.checkUpdate(); } catch (e) {} }, 2500);
    var tries = 0;
    (function poll() {
      var s = engineInfo();
      if ((!s || !s.ready) && tries < 40) {
        tries++;
        setTimeout(poll, 500);
      }
    })();
  });
})();

/* The playfield has one home at a time: under LIBRARY while the screen is idle, and inside the
   download card while a job runs, so the person waiting has something to watch. Any other card
   takes the band away entirely - it never sits behind something that is read. */
(function () {
  var field = document.getElementById("idleField");
  if (!field) return;
  var home = field.parentNode, homeNext = field.nextSibling;
  var card = document.getElementById("progCard");
  var others = ["doneCard", "errCard", "qualCard", "updateCard", "queueCard", "libPanel", "advPanel"]
    .map(function (id) { return document.getElementById(id); }).filter(Boolean);
  var meta = card ? card.querySelector(".prog-meta") : null;
  function sync() {
    var blocked = others.some(function (n) { return !n.classList.contains("hidden"); });
    var working = card && !card.classList.contains("hidden");
    if (blocked) {
      field.classList.add("hidden");
      if (field.parentNode !== home) home.insertBefore(field, homeNext);
      return;
    }
    if (working && meta) {
      // the game lives on the download card now, and only there
      if (field.parentNode !== card) card.insertBefore(field, meta);
      field.classList.remove("hidden");
      if (window.AKGame) window.AKGame.fit();
      return;
    }
    // idle: home has no band any more, so the field simply stays out of sight
    field.classList.add("hidden");
    if (field.parentNode !== home) home.insertBefore(field, homeNext);
  }
  var mo = new MutationObserver(sync);
  (card ? [card] : []).concat(others).forEach(function (n) {
    mo.observe(n, { attributes: true, attributeFilter: ["class"] });
  });
  sync();
})();

/* ==================== 2.9.86: the grab game ==================== */
/* Files drop through the band under LIBRARY and the grabber catches them. It runs by itself as a
   quiet idle loop; a tap anywhere in the band hands him the grabber to steer, and it takes itself
   back after a few seconds. No score, no numbers, nothing that counts. */
(function grabGame() {
  var band = document.getElementById("idleField");
  var cv = document.getElementById("grabCanvas");
  if (!band || !cv) return;
  var ctx = cv.getContext("2d");
  if (!ctx) return;

  var COL = { file: "#5b6790", fileEdge: "#8791b4", window: "#0b0f1c", audio: "#6b78a4",
          grab: "#cfd7ee", grabDim: "#8f9ac0", flash: "#ffd23f",
          rail: "rgba(255,255,255,.14)" };

  var W = 0, H = 0, dpr = 1;
  var files = [], grabX = 0, grabTarget = 0, manualUntil = 0, spread = 0.7;
  var flash = 0, raf = 0, lastTick = 0, running = false, spawned = 0, catches = 0;
  var reduced = false;
  try { reduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches; } catch (e) {}

  var GROUND = 0.86;      // share of the band height where the floor sits
  var FILE_W = 18, FILE_H = 14, GRAB_W = 34, GRAB_H = 19;
  var CLAW_LIFT = 4;      // the claw hangs above the ground line instead of standing on it

  function rand(a, b) { return a + Math.random() * (b - a); }

  function fit() {
    var r = band.getBoundingClientRect();
    if (r.width < 40) { band.classList.add("hidden"); stop(); return; }
    if (r.height < 110) { band.classList.add("short"); stop(); return; }
    band.classList.remove("short", "hidden");
    dpr = Math.min(2, window.devicePixelRatio || 1);
    var w = Math.round(r.width), h = Math.round(r.height);
    if (w === W && h === H && cv.width) {
      // Same size, but the band may have just come back from display:none (OPTIONS opened and
      // closed). The loop was stopped when it was hidden, so it has to be started again here or
      // the game comes back frozen - which is exactly what he saw on his phone.
      if (!reduced) start(); else draw();
      return;
    }
    var oldH = H, oldW = W;
    W = w; H = h;
    // The band changes height whenever OPTIONS opens or closes. Without this, a file that was
    // in the air ended up below the floor when the band shrank and was despawned on the next
    // tick - which is the file he watched disappear instead of being caught.
    if (oldH && oldH !== H && files.length) {
      var k = (H * GROUND) / (oldH * GROUND);
      files.forEach(function (f) { f.y = Math.max(0, Math.round(f.y * k)); f.grip = 0; });
    }
    if (oldW && oldW !== W) grabX = Math.max(GRAB_W / 2, Math.min(W - GRAB_W / 2, grabX));
    cv.width = Math.round(w * dpr); cv.height = Math.round(h * dpr);
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.imageSmoothingEnabled = false;
    if (!files.length) { seed(); }
    if (!reduced) start(); else draw();
  }

  function floorY() { return Math.round(H * GROUND); }

  function seed() {
    files = [];
    grabX = Math.round(W / 2);
    grabTarget = grabX;
    // three files already in the air, at three heights and three columns, so the
    // band reads as a scene on the first frame and on every frame after it
    files.push(mkFile(0.16));
    files.push(mkFile(0.48));
    files.push(mkFile(0.80));
    files[0].x = Math.round(W * 0.24);
    files[1].x = Math.round(W * 0.62);
    files[2].x = Math.round(W * 0.84);
    files[0].kind = "video";                 // one of each in the air: a clip and two notes read as
    files[1].kind = "audio";                 // what the app actually handles, not one shape repeated
    files[2].kind = "video";
  }

  function mkFile(at) {
    var kind = Math.random() < 0.5 ? "video" : "audio";
    return {
      kind: kind,
      x: Math.round(rand(18, Math.max(20, W - 18))),
      y: Math.round((at || 0) * (floorY() - FILE_H)),
      speed: rand(0.65, 1.10),      // px per tick, so a fall takes about 4.5-7.5 seconds
      caught: 0, sway: Math.random() * 6.28
    };
  }

  function spawn() {
    if (files.length >= 3) return;
    // Let the file that is arriving arrive alone: two files reaching the line at once means the
    // claw can only be under one of them, and the other falls past - which reads as a file that
    // vanished instead of being caught.
    var line = floorY() - CLAW_LIFT - 5;
    for (var i = 0; i < files.length; i++) {
      if (!files[i].caught && files[i].y + FILE_H > line - 90) return;
    }
    files.push(mkFile(0));
  }

  function tick() {
    var fy = floorY();
    var now = Date.now();
    var line = fy - CLAW_LIFT - 5;          // the file's foot sits just above the base, inside the jaws
    var reach = GRAB_W / 2 + 8;
    spawned += 1;
    if (spawned % 18 === 0) spawn();        // top the air back up to three

    var lowest = null;
    files.forEach(function (f) {
      if (f.caught) { f.caught += 1; return; }
      if (!f.grip) { f.y += f.speed; f.sway += 0.08; }   // a gripped file waits in the jaws
      if (!lowest || f.y > lowest.y) lowest = f;
    });

    // the grabber: he steers it for a few seconds after a tap, then it goes back to catching
    var mine = now <= manualUntil;
    if (!mine && lowest) grabTarget = lowest.x;
    var dx = grabTarget - grabX;
    // his hand is quicker than the idle drift; both still move in whole-pixel steps
    var top = mine ? 7 : 2.2;
    if (Math.abs(dx) > 0.6) grabX += Math.max(-top, Math.min(top, dx * (mine ? 0.55 : 0.28)));
    grabX = Math.max(GRAB_W / 2, Math.min(W - GRAB_W / 2, grabX));

    // the arms do the catching: they open over a file on its way down, and they shut on it
    // when it reaches the line - the catch lands when they are shut, not before
    var over = false, grip = null;
    files.forEach(function (f) {
      if (f.caught) { return; }
      if (Math.abs(f.x - grabX) > reach) { f.grip = 0; return; }
      var bottom = f.y + FILE_H;
      if (bottom >= line - 1) { f.grip = 1; grip = f; over = true; }
      else if (bottom > line - 74) { f.grip = 0; over = true; }
    });
    if (grip) spread = Math.max(0, spread - 0.34);          // shut, three ticks
    else if (over) spread = Math.min(1, spread + 0.20);     // open as it comes down
    else spread = Math.min(0.7, spread + 0.10);             // half open, waiting

    if (grip && spread <= 0.05) {                            // shut on it: that is the catch
      grip.caught = 1; grip.grip = 0; flash = 3; spread = 0; catches += 1;
    }

    files = files.filter(function (f) {
      if (f.caught && f.caught > 3) return false;      // snapped in and gone
      if (!f.caught && f.y > fy + 40) return false;    // slipped past the floor
      return true;
    });
    if (flash > 0) flash -= 1;
  }

  function px(x, y, w, h, c) {
    ctx.fillStyle = c;
    ctx.fillRect(Math.round(x), Math.round(y), w, h);
  }

  function drawFile(f) {
    // f.x is the file's centre, so a file the claw holds sits centred in the jaws instead of
    // hanging off to one side of them
    var x = Math.round(f.x) - (FILE_W >> 1), y = Math.round(f.y), w = FILE_W, h = FILE_H;
    if (f.caught) {
      // two frames of snap: the file shrinks toward the claw, then it is inside
      var t = f.caught;
      var armTop = floorY() - CLAW_LIFT - 3 - 16;
      if (t === 1) { w = 10; h = 8; x = Math.round(grabX - 5); y = armTop + 3; }
      else if (t === 2) { w = 6; h = 5; x = Math.round(grabX - 3); y = armTop + 7; }
      else { return; }
    }
    if (f.kind === "video") {
      px(x, y, w, h, COL.file);                      // the strip
      px(x, y, w, 1, COL.fileEdge);                  // its top edge
      px(x, y + h - 1, w, 1, COL.fileEdge);          // and its foot
      px(x + 2, y + 2, w - 4, h - 4, COL.window);    // the frame window
      if (!f.caught) {                               // a play mark inside the window
        var cx = x + (w >> 1) - 2, cy = y + 4;
        px(cx, cy, 2, 7, COL.fileEdge);
        px(cx + 2, cy + 1, 2, 5, COL.fileEdge);
        px(cx + 4, cy + 2, 2, 3, COL.fileEdge);
      }
    } else {
      px(x + w - 9, y + 1, 2, h - 7, COL.audio);     // the stem
      px(x + 1, y + h - 6, 8, 6, COL.audio);         // the head
      px(x + 2, y + h - 7, 6, 1, COL.audio);         // rounded top of the head
      px(x + w - 9, y + 1, 6, 2, COL.fileEdge);      // the flag
      px(x + 4, y + h - 4, 2, 2, COL.window);        // the hole in the head
    }
  }

  function drawGrab() {
    var gx = Math.round(grabX);
    var gy = floorY() - CLAW_LIFT;               // the base hangs, it does not stand on the line
    var baseY = gy - 3;                          // the base is 3px tall and never moves
    var armTop = baseY - 16;                     // arms are 16px tall, standing on the base
    var lean = Math.round(7 * (1 - spread));     // shut: tips lean 7px inward, so the arms form a V
    var tip = flash > 0 ? COL.flash : COL.grab;

    // the rail: one dashed pixel line from the top edge down to the arms' top, so it always
    // touches the claw. It travels with the claw and reads as the arm sliding along the top.
    for (var ry = 0; ry < armTop - 1; ry += 6) px(gx, ry, 1, 1, COL.rail);
    px(gx, armTop - 1, 1, 1, COL.rail);          // the last dash meets the claw, no floating gap
    px(gx - 3, 0, 7, 2, COL.rail);               // the carriage, on the top border

    for (var i = 0; i < 4; i++) {
      var sh = Math.round(lean * (3 - i) / 3);   // the top segment leans most, the foot stays put
      px(gx - 15 + sh, armTop + i * 4, 4, 4, COL.grab);   // left arm
      px(gx + 12 - sh, armTop + i * 4, 4, 4, COL.grab);   // right arm
    }
    px(gx - 15 + lean, armTop, 4, 4, tip);       // tips
    px(gx + 12 - lean, armTop, 4, 4, tip);
    px(gx - 15, baseY, 31, 3, COL.grabDim);      // the base: fixed anchor, same in every frame
  }

  function draw() {
    ctx.clearRect(0, 0, W, H);
    files.forEach(drawFile);
    drawGrab();
  }

  // One ticker and one only. Every stop bumps the generation, so a frame that is already in
  // flight can never schedule a second chain - two chains running at different phases is what
  // a freeze followed by a stutter looks like. Time is counted in fixed 83ms steps, capped at
  // three per frame, so a pause (OPTIONS, background, a slow frame) never turns into a burst.
  var gen = 0, acc = 0, lastTs = 0;

  function loop(ts) {
    if (!running) return;
    var mine = gen;
    var r = band.getBoundingClientRect();
    var onScreen = r.bottom > 8 && r.top < (window.innerHeight || 800);
    if (!lastTs) lastTs = ts;
    var dt = ts - lastTs;
    lastTs = ts;
    if (dt < 0 || dt > 500) dt = 83;
    if (!onScreen) {                       // the band is out of view: keep the loop, do no work
      acc = 0;
      if (gen === mine) raf = requestAnimationFrame(loop);
      return;
    }
    acc += dt;
    var steps = 0;
    while (acc >= 83 && steps < 3) { acc -= 83; tick(); steps += 1; }
    if (acc > 83) acc = 0;                 // drop a backlog rather than replay it
    if (steps) draw();
    if (gen === mine) raf = requestAnimationFrame(loop);
  }

  function start() {
    if (reduced || running) return;
    running = true; gen += 1; lastTs = 0; acc = 0;
    raf = requestAnimationFrame(loop);
  }

  function stop() {
    running = false; gen += 1;
    if (raf) cancelAnimationFrame(raf);
    raf = 0; lastTs = 0; acc = 0;
  }

  // a tap hands him the grabber; it lets go by itself a few seconds later
  /* The band is moved between two homes (under LIBRARY when idle, inside the download card while
     a job runs), so the outside needs to tell the loop to re-measure and to pause. */
  window.AKGame = {
    fit: function () { fit(); },
    pause: function () { stop(); },
    resume: function () { if (!band.classList.contains("hidden")) start(); }
  };

  document.addEventListener("visibilitychange", function () {
    if (document.hidden) stop(); else window.AKGame.resume();
  });

  function steer(ev) {
    var r = band.getBoundingClientRect();
    var x = (ev.touches ? ev.touches[0].clientX : ev.clientX) - r.left;
    grabTarget = Math.max(GRAB_W / 2, Math.min(W - GRAB_W / 2, x));
    manualUntil = Date.now() + 4000;
    if (reduced) { grabX = grabTarget; draw(); }
  }
  band.addEventListener("pointerdown", steer, { passive: true });
  band.addEventListener("pointermove", function (ev) {
    if (ev.buttons || (ev.pointerType === "touch" && Date.now() < manualUntil)) steer(ev);
  }, { passive: true });

  if (window.ResizeObserver) {
    var ro = new ResizeObserver(function () { fit(); });
    ro.observe(band);
  } else {
    window.addEventListener("resize", fit);
  }
  document.addEventListener("visibilitychange", function () {
    if (document.hidden) stop(); else start();
  });

  // test hook: advance the loop deterministically without waiting on real time
  window.__grab = { tick: function (n) { for (var i = 0; i < (n || 1); i++) tick(); draw(); },
                    draw: draw, files: function () { return files; }, grab: function () { return grabX; },
                    fit: fit, spawn: spawn,
                    spread: function () { return spread; },
                    ticks: function () { return spawned; },
                    catches: function () { return catches; },
                    running: function () { return running; },
                    setSpread: function (v) { spread = v; draw(); } };

  fit();
  setTimeout(fit, 60);
})();
