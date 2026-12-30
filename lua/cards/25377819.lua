-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25377819, "Hieratic Seal of Convocation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Hieratic\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "hieratic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
