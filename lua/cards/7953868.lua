-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7953868, "Blue-Blooded Oni", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material you control to target 1 Level 4 Zombie-Type monster in your Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
