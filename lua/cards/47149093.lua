-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47149093, "Crystal Brilliance", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can send this face-up card to the GY;", cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "crystal beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
