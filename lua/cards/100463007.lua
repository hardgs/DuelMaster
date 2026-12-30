-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100463007, "Dragon's Orb", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
