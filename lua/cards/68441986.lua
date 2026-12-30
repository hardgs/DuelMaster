-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68441986, "Ninjitsu Art of Mosquito Marching", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon up to 2 Level 4 or lower Insect monsters from your hand (with the same Level, if Summoning 2).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Insect", levelMax = 4 }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
