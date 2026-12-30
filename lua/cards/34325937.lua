-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34325937, "Unification of the Cubic Lords", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your Graveyard;", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "cubic" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
