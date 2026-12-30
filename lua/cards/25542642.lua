-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25542642, "Phantom Knights' Fog Blade", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "left_field" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:activate{ description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "the phantom knights" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
