-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20448151, "Clown Crew Rehearsal", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 monster from your hand or field;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "clown crew biancaviso" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
