-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4103668, "Tengu, the Winged Mayakashi", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy 1 Spell/Trap your opponent controls.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 1 } } }) end }
end)
