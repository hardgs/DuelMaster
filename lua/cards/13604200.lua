-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13604200, "Sage's Stone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Dark Magician\" from your hand or Deck.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", faceUp = true, attribute = "DARK", names = { "dark magician girl" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
