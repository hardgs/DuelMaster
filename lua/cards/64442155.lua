-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64442155, "Merciful Machine Angel", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 \"Cyber Angel\" Ritual Monster from your hand or field;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "cyber angel" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 1, max = 1 } }, pos = "bottom" }) end }
end)
