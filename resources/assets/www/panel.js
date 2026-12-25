(function () {
  var $ = function (id) { return document.getElementById(id); };
  var link = "";
  var done = false;
  var kind = "video";          // video or audio, chosen by the user

  var formats = [];            // what the link offers
  var hasVideo = true;

  function hostOf(u) {
    try { return String(new URL(u).hostname).replace(/^www\./, "").replace(/^m\./, ""); } catch (e) { return ""; }
  }

  /** Site name we know from the link alone, before anything is fetched. */
  function siteOf(u) {
    var h = hostOf(u);
    if (/youtu\.be$|youtube\.com$/.test(h)) return "YouTube";
    if (/tiktok\.com$/.test(h)) return "TikTok";
    if (/instagram\.com$/.test(h)) return "Instagram";
    if (/facebook\.com$|fb\.watch$/.test(h)) return "Facebook";
    if (/twitter\.com$|^x\.com$/.test(h)) return "X";
    if (/soundcloud\.com$/.test(h)) return "SoundCloud";
    return h;
  }

  /** The link as one readable line: no scheme, no www, trimmed in the middle. */
  function shortLink(u) {
    var s = String(u || "").replace(/^https?:\/\//i, "").replace(/^www\./i, "").replace(/^m\./i, "");
    return s.length > 58 ? s.slice(0, 34) + "\u2026" + s.slice(-20) : s;
  }

  var t0 = 0, tLink = 0, tRows = 0, lastCount = -1;

  // decimal, like the main screen: the same file must not read 74.2 MB on the sheet and
  // 70.8 MB in this panel (that is what dividing by 1024 while calling it MB did)
  var SIZE_STEP = 1000;
  function sizeText(bytes) {
    if (!bytes) return "";
    var u = ["B", "KB", "MB", "GB"], i = 0, n = bytes;
    while (n >= SIZE_STEP && i < u.length - 1) { n = n / SIZE_STEP; i++; }
    var out = i === 0 ? String(Math.round(n)) : n.toFixed(1).replace(/\.0$/, "");
    return out + " " + u[i];
  }

  function close() {
    if (done) return;
    done = true;
    try { AKPanel.close(); } catch (e) { /* closing anyway */ }
  }

  function row(opts) {
    var li = document.createElement("li");
    var b = document.createElement("button");
    b.type = "button";
    b.className = "row" + (opts.best ? " best" : "");
    var res = document.createElement("span");
    res.className = "res";
    res.textContent = opts.res;
    var size = document.createElement("span");
    size.className = "size";
    size.textContent = opts.size || "";
    var sub = document.createElement("span");
    sub.className = "sub";
    sub.textContent = opts.sub || "";
    b.appendChild(res);
    b.appendChild(size);
    b.appendChild(sub);
    if (opts.onPick) b.onclick = function (ev) {
      li.classList.add("picked");
      opts.onPick(ev);
    };
    li.appendChild(b);
    return li;
  }

  /**
   * The first frame the panel can be read: the link itself, the site it came from, and one row
   * that starts the best download straight away. Nothing here waits on the network.
   */
  function paintNow() {
    var t = $("title");
    t.textContent = shortLink(link);
    t.classList.add("linkline");
    t.title = link;
    $("host").textContent = siteOf(link);
    var box = $("list");
    box.innerHTML = "";
    box.appendChild(row({
      res: "AUTO", best: true,
      sub: "start now, best video + audio",
      onPick: function () { pick("", "video", "mp3", "192"); }
    }));
    var li = document.createElement("li");
    li.className = "row loading";
    li.innerHTML = '<span class="spin"></span><span>Reading qualities...</span>';
    box.appendChild(li);
    if (t0) requestAnimationFrame(function () { if (!tLink) tLink = Date.now() - t0; });
  }

  function paintKind() {
    [].forEach.call($("kindChips").querySelectorAll(".chip"), function (c) {
      c.classList.toggle("active", c.getAttribute("data-kind") === kind);
    });
  }

  /** Rebuilds the list for the chosen kind: video qualities or audio bitrates. */
  function renderList() {
    var box = $("list");
    box.innerHTML = "";
    if (kind === "audio") {
      box.appendChild(row({
        res: "AUTO", best: true,
        sub: "audio only, best bitrate",
        onPick: function () { pick("", "audio", "mp3", "0"); }
      }));
      [["320", "highest"], ["192", "balanced"], ["128", "smallest"]].forEach(function (b) {
        box.appendChild(row({
          res: b[0],
          size: "kbps",
          sub: "MP3 \u00b7 " + b[1],
          onPick: function () { pick("", "audio", "mp3", b[0]); }
        }));
      });
      box.appendChild(row({
        res: "M4A", sub: "audio only, kept as m4a",
        onPick: function () { pick("", "audio", "m4a", "0"); }
      }));
      $("hint").textContent = "Tap a quality to start. It keeps downloading in the background.";
      return;
    }
    box.appendChild(row({
      res: "AUTO", best: true,
      // AUTO asks the engine for bv*+ba, so it fetches the best video and merges the best audio
      // into it: it is not the instant single-file path, and "works right away" said it was
      sub: "best video + best audio, no picking needed",
      onPick: function () { pick("", "video", "mp3", "192"); }
    }));
    /* Every quality the link offers, once per height: the same list the full screen shows,
       with the best variant of each height (muxed first, then higher frame rate, then bigger). */
    var best = {};
    formats.forEach(function (f) {
      var key = f.height || 0;
      if (!key) return;                       // audio-only entries belong in the AUDIO tab
      var cur = best[key];
      var score = (f.muxed ? 4 : 0) + (f.fps >= 50 ? 2 : 0) + ((f.tbr || 0) / 10000);
      if (!cur || score > cur.score) best[key] = { f: f, score: score };
    });
    var heights = Object.keys(best).map(Number).sort(function (a, b) { return b - a; });
    heights.forEach(function (h) {
      var f = best[h].f;
      var bits = [];
      if (f.ext) bits.push(f.ext);
      if (f.fps && f.fps >= 50) bits.push(f.fps + "fps");
      if (f.hdr) bits.push("HDR");
      bits.push("with audio");
      box.appendChild(row({
        res: h + "p",
        size: sizeText(f.size),
        sub: bits.filter(Boolean).join(" \u00b7 "),
        onPick: function () { pick(f.id, "video", "mp3", "192"); }
      }));
    });
    if (!heights.length) {
      box.appendChild(row({
        res: "AUTO", best: true, sub: "best video + best audio",
        onPick: function () { pick("", "video", "mp3", "192"); }
      }));
    }
    $("hint").textContent = "Tap a quality to start. It keeps downloading in the background.";
  }

  function renderFormats(list, data) {
    formats = list || [];
    hasVideo = formats.length > 0;
    // An audio-only source opens on AUDIO instead of forcing a video download.
    if (!hasVideo) kind = "audio";
    paintKind();
    renderList();
    var box = $("list");
    var thumb = $("thumb");
    if (data && data.thumbnail) {
      thumb.src = data.thumbnail;
      thumb.classList.remove("hidden");
      thumb.onerror = function () { thumb.classList.add("hidden"); };
    }
  }

  var lastRaw = "";

  /** A short human line and a Try again button. The engine's own text stays in the log. */
  function showError(msg, raw) {
    lastRaw = raw || msg || "";
    var box = $("list");
    box.innerHTML = "";
    var li = document.createElement("li");
    li.className = "row err";
    li.textContent = shortLine(msg);
    box.appendChild(li);
    $("hint").classList.add("hidden");
    var r = $("retry");
    if (r) r.classList.remove("hidden");
    // the link may still download even when its format list cannot be read
    if ($("best")) $("best").classList.remove("hidden");
    if ($("copylog")) $("copylog").classList.remove("hidden");
  }

  /** Keeps anything that looks like a Java or yt-dlp dump off the panel. */
  function shortLine(msg) {
    var t = String(msg || "").trim();
    if (!t) return "This link could not be read. Try again.";
    if (/exception|traceback|error:|unparseable|parse error|\.java:|\.kt:|\bat [a-z]+\.[a-z]+\.|"/i.test(t) || t.length > 90) {
      return "This link could not be read. Try again.";
    }
    return t;
  }

  function pick(formatId, mode, audioFormat, bitrate) {
    if (mode) kind = mode;   // the done line names the folder, so the mode has to be the one picked
    $("hint").textContent = "Starting the download...";
    var canClose = true;
    try { canClose = AKPanel.canNotify ? AKPanel.canNotify() : true; } catch (e) { canClose = true; }
    try {
      AKPanel.download(link, formatId, mode || "video", audioFormat || "mp3", bitrate || "192");
    } catch (e) {
      showError("Could not start the download");
      return;
    }
    if (canClose) { setTimeout(close, 450); return; }
    // No notification permission: nothing will appear in the shade, so this sheet stays and
    // becomes the progress display. No percentage - the sheet never prints numbers.
    var box = $("list");
    box.innerHTML = "";
    var li = document.createElement("li");
    li.className = "row loading";
    li.innerHTML = '<span class="spin"></span><span id="live">Downloading...</span>';
    box.appendChild(li);
    $("hint").textContent = "Keep this open. The download shows here because notifications are off.";
    if ($("cancel")) $("cancel").textContent = "HIDE";
  }

  window.PanelUI = {
    start: function (l) {
      if (!l) return;
      window.PanelUI.started = String(l);
      link = String(l || "");
      t0 = Date.now(); tLink = 0; tRows = 0; lastCount = -1;
      done = false;
      formats = [];
      kind = "video";
      if ($("retry")) $("retry").classList.add("hidden");
      if ($("best")) $("best").classList.add("hidden");
      if ($("copylog")) $("copylog").classList.add("hidden");
      paintKind();
      $("hint").classList.remove("hidden");
      $("hint").textContent = "Tap a quality to start. It keeps downloading in the background.";
      paintNow();
      // The read runs behind the painted panel and fills the list in when it lands.
      try { AKPanel.formats(link); } catch (e) { showError("Could not read this link"); }
    },
    /** First frame with the link on screen, and first frame with real qualities. */
    metrics: function () { return { link_ms: tLink, rows_ms: tRows }; },
    event: function (json) {
      var e;
      try { e = JSON.parse(json); } catch (err) { return; }
      if (e.kind === "formats") {
        if (done) return;
        if (e.data && e.data.partial) return;     // only a whole read replaces the list
        var list = (e.data && e.data.formats) || [];
        if (list.length < lastCount) return;      // a later, thinner read never replaces a fuller one
        lastCount = list.length;
        var t = $("title");
        t.classList.remove("linkline");
        t.textContent = e.msg || shortLink(link);
        renderFormats(list, e.data || {});
        if (e.data && e.data.thin) {
          // thin means fewer than three heights, which can be two: the old line claimed one
          $("hint").textContent = "This link lists only a few qualities. AUTO still works.";
        }
        if (!tRows) tRows = Date.now() - t0;
      } else if (e.kind === "formats_error") {
        if (done) return;
        $("title").textContent = "AK Grab";
        showError(e.msg || "This link is not supported", (e.data && e.data.raw) || e.msg || "");
      } else if (e.kind === "progress") {
        var live = $("live");
        if (live) live.textContent = "Downloading...";
      } else if (e.kind === "done") {
        var fin = $("live");
        if (fin) {
          fin.textContent = "Saved";
          // the engine reports the folder it actually filed into, so this line cannot drift from
          // its rule. No name and no folder to go on means it says just "Saved."
          var where = (e.data && e.data.file && e.data.file.folder) || "";
          $("hint").textContent = where ? "Saved in " + where + "." : "Saved.";
          setTimeout(close, 900);
        }
      } else if (e.kind === "error") {
        showError(e.msg || "The download could not start");
      }
    }
  };

  $("kindChips").addEventListener("click", function (ev) {
    var b = ev.target.closest(".chip");
    if (!b) return;
    var next = b.getAttribute("data-kind");
    if (next === "video" && !hasVideo) {
      $("hint").textContent = "This link has no video, only audio";
      return;
    }
    kind = next;
    paintKind();
    renderList();
  });

  var copyBtn = $("copylog");
  if (copyBtn) copyBtn.onclick = function () {
    var text = "link: " + link + "\ndetail: " + lastRaw;
    try { AKPanel.copy(text); } catch (err) {}
    copyBtn.textContent = "COPIED";
    setTimeout(function () { copyBtn.textContent = "COPY LOG"; }, 1500);
  };

  var bestBtn = $("best");
  if (bestBtn) bestBtn.onclick = function () {
    bestBtn.classList.add("hidden");
    pick("", "video", "mp3", "192");
  };

  var retryBtn = $("retry");
  if (retryBtn) retryBtn.onclick = function () {
    retryBtn.classList.add("hidden");
    if (link) window.PanelUI.start(link); else close();
  };

  $("close").onclick = close;
  $("cancel").onclick = close;
  $("backdrop").onclick = close;
  document.addEventListener("keydown", function (ev) {
    if (ev.key === "Escape") close();
  });

  // The link comes from the activity as this script parses: the sheet is readable on its first
  // frame instead of waiting for the page to finish loading.
  var boot = "";
  try { boot = AKPanel.link(); } catch (e) { boot = ""; }
  if (boot) window.PanelUI.start(boot);
})();
