-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5383983, "Divine Anima Infinity the Creation Cubic Overlord", function(c)
  c:quick{ range = { "monster" }, description = "and if you do, destroy 1 card your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 3 \"Vijam the Cubic Seed\" from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "vijam the cubic seed" } }, n = { min = 0, max = 3 } }, pos = "attack" }) end }
end)
