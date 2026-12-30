-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95004025, "Majesty Maiden, the True Dracocaster", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can add 1 \"True Draco\" or \"True King\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "true draco" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
