-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17418744, "Photon Sanctuary", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 \"Photon Tokens\" (Thunder-Type/LIGHT/Level 4/ATK 2000/DEF 0) in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", pos = "defense", attribute = "LIGHT", names = { "photon tokens" }, level = 4, atk = 2000, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
