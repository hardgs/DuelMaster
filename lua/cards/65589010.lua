-- GENERATED from src/game/scripts/gen/65589010.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(65589010, "Dogmatika Nation", function(c)
  c:continuous{
    range = { "field" },
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return (g:monsters("both").some(function(h) return (h.uid == t.uid) end) and (tostring((truthy(t.name) and t.name or (""))).toLowerCase().includes("dogmatika") or (tostring((truthy(t.race) and t.race or (""))).toLowerCase() == "dogmatika"))) end,
    description = "dogmatika monsters cannot be targeted with card effects.",
  }
end)
