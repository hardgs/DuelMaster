-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21846145, "Abduction", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish 1 monster from your Deck or Extra Deck with the same original Type, Attribute, and Level/Rank/Link Rating", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
