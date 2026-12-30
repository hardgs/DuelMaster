-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(101404051, "Dimensional Ascension", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 monster that mentions \"Endless Darkness\" from your GY or banishment, or if you activated this card the turn your opponent activated a card or effect", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "endless darkness" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
