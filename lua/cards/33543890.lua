-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33543890, "Drytron Beta Rastaban", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 other \"Drytron\" monster, or 1 Ritual Monster, from your hand or field;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "drytron" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
