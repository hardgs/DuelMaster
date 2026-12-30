-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20057949, "Inherited Fortune", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 \"Fortune Lady\" monsters from your hand during your next Standby Phase.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "fortune lady" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
