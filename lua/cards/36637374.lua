-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36637374, "Branded Opening", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "extra", filter = { where = "extra", who = "both", kind = "monster", pos = "defense", names = { "despia" }, exclude = "fusion monsters", isFusion = true }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
