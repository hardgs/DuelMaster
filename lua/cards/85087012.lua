-- GENERATED from src/game/scripts/gen/85087012.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(85087012, "Card Trooper", function(c)
  c:ignition{
    description = "Send up to 3 cards from the top of your Deck to the GY; this card gains 500 ATK for each (end of turn).",
    condition = function(g) return (g:deckCount(g.player) > 0) end,
    limit = { count = 1 },
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1", "Send 2", "Send 3" })
      local k = math.min((opt + 1), g:deckCount(g.player))
      g:mill(g.player, k)
      g:modifyStat(g.card, { atk = (500 * k) }, { duration = "end_turn" })
    end,
  }
end)
