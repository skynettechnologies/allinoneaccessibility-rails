(function (o) {
  var d = document, w = window;

  function add() {
    if (d.getElementById(o.id)) return;
    var s = d.createElement("script");
    s.id = o.id;
    s.src = o.src;
    s.async = true;
    d.head.appendChild(s);
  }

  function schedule() {
    if (o.strategy === "head") add();
    else if (o.strategy === "delay") w.setTimeout(add, o.delay);
    else if (w.requestIdleCallback) w.requestIdleCallback(add, { timeout: 3000 });
    else w.setTimeout(add, 200);
  }

  if (d.readyState === "complete") schedule();
  else w.addEventListener("load", schedule);

  if (!o.turbo || w.__aioaTurbo || !w.WeakSet) return;
  w.__aioaTurbo = true;

  var MARK = "data-aioa-turbo";
  var WIDGET = "[id^='aioa'],[class^='aioa'],[class*=' aioa'],[id^='accessibility'],[class^='accessibility']," +
    "[class*=' accessibility'],#focus-navigation-panel,#focus-navigation-reopen";
  var page = new WeakSet();

  function each(list, fn) {
    Array.prototype.forEach.call(list, fn);
  }

  function markPage(body) {
    if (body) each(body.children, function (el) { if (!el.hasAttribute(MARK)) page.add(el); });
  }

  function isWidget(el) {
    return el.hasAttribute(MARK) || (!page.has(el) && el.matches(WIDGET));
  }

  if (d.readyState === "loading") d.addEventListener("DOMContentLoaded", function () { markPage(d.body); });
  else markPage(d.body);
  d.addEventListener("turbo:load", function () { markPage(d.body); });

  d.addEventListener("turbo:before-cache", function () {
    each(d.body.children, function (el) { if (isWidget(el)) el.setAttribute(MARK, ""); });
  });

  d.addEventListener("turbo:before-render", function (e) {
    var next = e.detail && e.detail.newBody, body = d.body;
    if (!next || !body || e.detail.renderMethod === "morph" || !d.getElementById(o.id)) return;
    var i, el, kids, anchor, lead = true;
    for (i = next.children.length - 1; i >= 0; i--) {
      if (next.children[i].hasAttribute(MARK)) next.removeChild(next.children[i]);
    }
    markPage(next);
    anchor = next.firstChild;
    kids = Array.prototype.slice.call(body.children);
    for (i = 0; i < kids.length; i++) {
      el = kids[i];
      if (!isWidget(el)) { lead = false; continue; }
      el.setAttribute(MARK, "");
      if (lead) next.insertBefore(el, anchor); else next.appendChild(el);
    }
    each(body.classList, function (c) {
      if (/^(aioa|accessibility)[-_]/.test(c)) next.classList.add(c);
    });
  });

  d.addEventListener("turbo:before-morph-element", function (e) {
    var el = e.target;
    if (el.parentNode === d.body && isWidget(el)) e.preventDefault();
  });

  function adjusted() {
    return !!d.querySelector(".aioa-widget-wrapper.aioafo");
  }

  function framed(link) {
    var target = link.getAttribute("data-turbo-frame"), frame;
    if (target) return target !== "_top";
    frame = link.closest("turbo-frame");
    return !!frame && frame.getAttribute("target") !== "_top";
  }

  d.addEventListener("turbo:click", function (e) {
    var link = e.target;
    if (!adjusted() || !link || !link.closest) return;
    if (framed(link) || link.hasAttribute("data-turbo-stream")) return;
    e.preventDefault();
  });

  d.addEventListener("turbo:visit", function (e) {
    if (e.detail && e.detail.action === "restore" && adjusted()) w.location.reload();
  });

  var rendered = false, watched = false, on = false, found;
  d.addEventListener("turbo:render", function () { rendered = true; });

  function watch() {
    var el = d.querySelector(".aioa-widget-wrapper");
    if (watched || !el) return watched;
    watched = true;
    on = el.classList.contains("aioafo");
    new MutationObserver(function () {
      var now = el.classList.contains("aioafo");
      if (now && !on && rendered) w.setTimeout(function () { w.location.reload(); }, 400);
      on = now;
    }).observe(el, { attributes: true, attributeFilter: ["class"] });
    return true;
  }

  found = new MutationObserver(function () { if (watch()) found.disconnect(); });
  function lookForWidget() {
    if (!watch() && d.body) found.observe(d.body, { childList: true });
  }
  if (d.readyState === "loading") d.addEventListener("DOMContentLoaded", lookForWidget);
  else lookForWidget();
  d.addEventListener("turbo:load", lookForWidget);
})
