-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94207108, "Marincess Wonder Heart", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Link-3 or lower \"Marincess\" monster from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "marincess" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
