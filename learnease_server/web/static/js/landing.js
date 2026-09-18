// Learnease landing attribution capture (POC ch.3.1 + Q31).
//
// Captures UTM params + invite code into a first-party cookie (`le_attrib`)
// with a first-seen timestamp. The signup endpoint (Sprint 1) reads this
// cookie to set acquired_via + owning_agent_id. Invite codes override
// organic attribution within a 30-day window — enforced server-side;
// this cookie is the client-side carrier only.
(function () {
  'use strict';

  var COOKIE_NAME = 'le_attrib';
  var MAX_AGE_DAYS = 30;

  function readQuery() {
    var out = {};
    var search = window.location.search;
    if (!search) return out;
    search
      .replace(/^\?/, '')
      .split('&')
      .forEach(function (part) {
        var kv = part.split('=');
        if (!kv[0]) return;
        out[decodeURIComponent(kv[0])] = decodeURIComponent(kv[1] || '');
      });
    return out;
  }

  function readCookie() {
    var match = document.cookie.match(
      new RegExp('(?:^|; )' + COOKIE_NAME + '=([^;]*)'),
    );
    if (!match) return null;
    try {
      return JSON.parse(decodeURIComponent(match[1]));
    } catch (e) {
      return null;
    }
  }

  function writeCookie(value) {
    var expires = new Date(
      Date.now() + MAX_AGE_DAYS * 24 * 60 * 60 * 1000,
    ).toUTCString();
    document.cookie =
      COOKIE_NAME +
      '=' +
      encodeURIComponent(JSON.stringify(value)) +
      '; expires=' +
      expires +
      '; path=/; SameSite=Lax';
  }

  function capture() {
    var q = readQuery();
    var prev = readCookie() || {};
    var now = new Date().toISOString();

    var next = {
      utm_source: q.utm_source || prev.utm_source || null,
      utm_medium: q.utm_medium || prev.utm_medium || null,
      utm_campaign: q.utm_campaign || prev.utm_campaign || null,
      // A fresh invite link always wins over an older organic cookie here;
      // the server applies the final 30-day override rule at signup.
      invite_code: q.agent || q.invite || prev.invite_code || null,
      first_seen: prev.first_seen || now,
      last_seen: now,
    };

    // Only write when there is something worth attributing.
    if (
      next.utm_source ||
      next.utm_medium ||
      next.utm_campaign ||
      next.invite_code
    ) {
      writeCookie(next);
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', capture);
  } else {
    capture();
  }
})();
