-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44190146, "Grandpa Demetto", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from \"Princess Cologne\" you control;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", attribute = "DARK", level = 8, atk = 0, isNormal = true }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
