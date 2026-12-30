-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94151981, "Xyz Armor Torpedo", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 2 materials from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects, also negate the effects of all face-up monsters they control." }
end)
