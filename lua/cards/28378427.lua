-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28378427, "Damage Condenser", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card;", condition = function(g) return kit.check_cond(g, { t = "event", event = "damage_dealt", who = "me" }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "attack" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
