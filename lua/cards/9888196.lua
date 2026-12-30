-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9888196, "Ally of Justice Decisive Armor", function(c)
  c:ignition{ range = { "monster" }, description = "Send 1 card from your hand to the Graveyard to destroy all Spell/Trap Cards your opponent controls.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
