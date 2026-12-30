-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40771118, "Sentence of Doom", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add them to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Fiend", names = { "destiny board" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
