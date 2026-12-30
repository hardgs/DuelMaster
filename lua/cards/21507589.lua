-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21507589, "Fish and Swaps", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card to target 2 of your banished Fish, Sea Serpent, or Aqua-Type monsters;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
