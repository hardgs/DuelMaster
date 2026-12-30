-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29369059, "Yummy\u{2606}Surprise", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return them to the hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Beast", attribute = "LIGHT" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "yummy" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
