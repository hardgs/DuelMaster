-- GENERATED from src/game/scripts/gen/39507162.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(39507162, "Blade Knight", function(c)
  c:continuous{
    stat = { atk = function(g) return ((#g:hand(g.player) <= 1) and 400 or 0) end },
    appliesTo = function(g, t) return (t.uid == g.card.uid) end,
    description = "Gains 400 ATK while you have 1 or less cards in your hand.",
  }
end)
