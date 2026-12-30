-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91946859, "Incarnated Machine Angel", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Tribute 1 \"Cyber Angel\" Ritual Monster from your hand or field;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "cyber angel" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "cyber angel" }, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
