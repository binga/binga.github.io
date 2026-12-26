(function () {
  function initRecommendations() {
    var filtersEl = document.getElementById("recFilters");
    var listEl = document.getElementById("recList");
    var countEl = document.getElementById("recCount");
    if (!filtersEl || !listEl || !countEl) return;

    var entries = Array.prototype.slice.call(listEl.querySelectorAll(".rec-entry"));
    var yearGroups = Array.prototype.slice.call(listEl.querySelectorAll(".rec-year-group"));
    var total = entries.length;

    function applyFilter(activeTag) {
      var visibleCount = 0;

      entries.forEach(function (entry) {
        var tags = entry.getAttribute("data-tags") || "";
        var match = activeTag === "all" || tags.indexOf("|" + activeTag + "|") !== -1;
        entry.hidden = !match;
        if (match) visibleCount += 1;
      });

      yearGroups.forEach(function (group) {
        var hasVisible = group.querySelector(".rec-entry:not([hidden])") !== null;
        group.hidden = !hasVisible;
      });

      countEl.textContent = "Showing " + visibleCount + " of " + total + " articles";
    }

    filtersEl.addEventListener("click", function (e) {
      var btn = e.target.closest(".tag-btn");
      if (!btn) return;

      var btns = filtersEl.querySelectorAll(".tag-btn");
      for (var i = 0; i < btns.length; i++) {
        btns[i].classList.remove("active");
        btns[i].setAttribute("aria-pressed", "false");
      }
      btn.classList.add("active");
      btn.setAttribute("aria-pressed", "true");
      applyFilter(btn.getAttribute("data-tag") || "all");
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initRecommendations);
  } else {
    initRecommendations();
  }
})();
