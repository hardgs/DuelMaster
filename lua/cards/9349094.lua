-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9349094, "Sacred Tree Beast, Hyperyton", function(c)
  c:quick{ range = { "monster" }, description = "You can detach 1 material of the same type (Monster, Spell, or Trap) from this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
