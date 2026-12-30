-- GENERATED from src/game/scripts/gen/295517.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(295517, "A Legendary Ocean", function(c)
  c:continuous{
    range = { "field" },
    stat = { atk = 200 },
    appliesTo = function(g, t) return (g:monsters("both").some(function(h) return (h.uid == t.uid) end) and (tostring((truthy(t.attribute) and t.attribute or (""))).toLowerCase() == "water")) end,
    description = "All water monsters gain 200 ATK.",
  }
end)
