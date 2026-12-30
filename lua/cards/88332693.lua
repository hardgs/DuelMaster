-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88332693, "Assault Mode Zero", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 Synchro Monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "/assault mode" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
