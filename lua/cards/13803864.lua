-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13803864, "Mokey Mokey King", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon as many \"Mokey Mokey\" as possible from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "mokey mokey" } }, n = { min = 1, max = 99 } }, pos = "attack" }) end }
end)
