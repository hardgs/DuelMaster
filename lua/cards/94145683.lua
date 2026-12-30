-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94145683, "Swallow's Nest", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Tribute 1 face-up Winged Beast-Type monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", faceUp = true, race = "Beast" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
