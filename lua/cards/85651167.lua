-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85651167, "Gearfried the Red-Eyes Iron Knight", function(c)
  c:ignition{ range = { "monster" }, description = "you can destroy 1 Spell/Trap your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "red-eyes" }, levelMax = 7 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
