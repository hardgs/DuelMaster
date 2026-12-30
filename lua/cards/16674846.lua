-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16674846, "Spirit Force", function(c)
  c:quick{ range = { "monster" }, description = "you can add 1 Warrior-Type Tuner monster with 1500 or less DEF from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", typeInc = "Tuner", exclude = "graveyard" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
