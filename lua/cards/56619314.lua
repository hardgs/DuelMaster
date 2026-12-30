-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56619314, "D/D/D Dragon King Pendragon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Tribute 1 Dragon-Type monster and 1 other Fiend-Type monster from your hand and/or your side of the field;", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Dragon" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 500 ATK" }
end)
