-- GENERATED from src/game/scripts/gen/44947065.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(44947065, "Burden of the Mighty", function(c)
  c:continuous{
    range = { "spell" },
    stat = { atk = function(g, t) return ((-100) * tonumber((truthy(t.level) and t.level or (0)))) end },
    appliesTo = function(g, t) return (g:monsters(g:opponentOf(g.player)).some(function(h) return (h.uid == t.uid) end) and not truthy(t.raw.faceDown)) end,
    description = "Each face-up opponent monster loses 100 ATK x its own Level.",
  }
end)
