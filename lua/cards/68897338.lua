-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68897338, "The Fabled Behilmoth", function(c)
  c:trigger{ range = { "grave" }, description = "You can banish this card;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, event = "sent_to_grave", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "fabled" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
