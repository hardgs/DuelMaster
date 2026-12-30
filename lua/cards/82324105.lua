-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82324105, "Limit Impulse", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send 2 cards from your hand to the GY;", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "soul tokens" }, level = 1, atk = 0, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
