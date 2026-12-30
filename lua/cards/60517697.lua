-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60517697, "Poseidra Abyss, the Atlantean Dragon Lord", function(c)
  c:trigger{ range = { "grave" }, description = "You can discard 1 card to the GY;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Aqua", levelMax = 3 }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)
