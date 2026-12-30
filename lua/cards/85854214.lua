-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85854214, "Hero's Rule 2", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the activation of a Spell, Trap, or Effect Monster's effect that targets a card(s) in the Graveyard, and destroy it.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
