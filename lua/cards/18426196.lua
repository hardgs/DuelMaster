-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18426196, "Noble Knight Joan", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the Graveyard then target 1 Level 4 or lower Warrior-Type monster in your Graveyard;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
