-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49702428, "Dark Burning Attack", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy all face-up monsters your opponent controls.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "dark magician girl" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
