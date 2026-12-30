-- GENERATED from src/game/scripts/gen/39512984.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(39512984, "Gem-Knight Master Diamond", function(c)
  c:continuous{
    stat = { atk = function(g) return (#g:grave(g.player).filter(function(h) return (h.name.toLowerCase().includes("gem-") or h.name.toLowerCase().includes("gem-")) end) * 100) end },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Gains 100 ATK for each \"gem-\" monster in your GY.",
  }
end)
