-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93912845, "Revival Gift", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Its effects are negated.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "permanent" }) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", race = "Fiend", attribute = "DARK", names = { "gift fiend tokens" }, level = 3, atk = 1500, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
