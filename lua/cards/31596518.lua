-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31596518, "Eidos the Underworld Monarch", function(c)
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand or Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
