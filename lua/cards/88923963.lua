-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88923963, "Noble Knight Iyvanne", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Noble Knight Token\" (Warrior/LIGHT/Level 4/ATK 1000/DEF 1000), also you cannot Special Summon monsters for the rest of this turn, except \"Noble Knight\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "field", who = "me", kind = "monster", attribute = "LIGHT", names = { "noble knight token" }, exclude = "noble knight", level = 4, atk = 1000, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
