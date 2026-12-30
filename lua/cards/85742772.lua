-- GENERATED from src/game/scripts/gen/85742772.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(85742772, "Gravity Bind", function(c)
  c:continuous{
    range = { "spell" },
    props = { "cannot_attack" },
    appliesTo = function(g, t) return (tonumber((truthy(t.level) and t.level or (0))) >= 4) end,
    description = "Level 4 or higher monsters cannot attack.",
  }
end)
