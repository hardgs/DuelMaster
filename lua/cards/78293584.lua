-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78293584, "Filia Diabell", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 8 or higher \"Diabell\" monster from your Deck to your hand, or if only your opponent controls a monster", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "diabell" }, levelMin = 8, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon it instead.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
