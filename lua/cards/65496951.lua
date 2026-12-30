-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65496951, "Vaalmonica Disarmonia", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 500 LP", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "you can add 1 \"Vaalmonica\" card from your GY to your hand, except \"Vaalmonica Disarmonia\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "vaalmonica" }, exclude = "vaalmonica disarmonia" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
