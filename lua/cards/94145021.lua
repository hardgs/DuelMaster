-- GENERATED from src/game/scripts/gen/94145021.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(94145021, "Droll & Lock Bird", function(c)
  c:trigger{
    event = "added_to_hand",
    range = { "hand" },
    speed = 2,
    description = "If a card is added from the Main Deck to your opponent's hand: send this card to the GY; for the rest of this turn they cannot add/draw (log approximation).",
    condition = function(g) return ((g.event.player == g:opponentOf(g.player)) and (g.event.from == "deck")) end,
    operation = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
      g:log("Your opponent cannot add cards from the Deck to the hand for the rest of the turn (approximation).")
    end,
  }
end)
