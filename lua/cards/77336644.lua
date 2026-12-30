-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77336644, "Red Dragon Archfiend/Assault Mode", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Red Dragon Archfiend\" from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", names = { "red dragon archfiend" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
