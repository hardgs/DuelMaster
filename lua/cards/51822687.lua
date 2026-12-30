-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51822687, "Expurrely Happiness", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in response to this effect's activation if this card has a Level 1 \"Purrely\" monster as material." }
  c:ignition{ range = { "monster" }, description = "Inflict 1500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1500, who = "opponent" }) end }
end)
