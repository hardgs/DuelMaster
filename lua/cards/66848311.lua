-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66848311, "Ashened for Eternity", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "You can add 1 \"Veidos the Eruption Dragon of Extinction\" or 1 \"Ashened\" monster from your GY to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", names = { "veidos the eruption dragon of extinction" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
