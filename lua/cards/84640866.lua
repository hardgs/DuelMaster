-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84640866, "Network Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish it face-down.", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = true }) end }
end)
