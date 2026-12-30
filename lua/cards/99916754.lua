-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99916754, "Naturia Exterio", function(c)
  c:ignition{ range = { "monster" }, description = "you can negate the activation of a Spell/Trap Card, and destroy it, by removing from play 1 card from your Graveyard, then sending the top card of your Deck to the Graveyard.", condition = function(g) return kit.check_cond(g, { t = "selfOnField" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
