-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37383714, "Soul Rope", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 1000 LP;", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
