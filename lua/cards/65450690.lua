-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65450690, "Ritual Foregone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Pay 1000 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
