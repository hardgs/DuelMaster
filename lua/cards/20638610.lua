-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20638610, "Dragon's Rebirth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "banish that target, and if you do, Special Summon 1 Dragon monster from your hand or GY.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Dragon" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
