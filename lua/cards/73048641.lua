-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73048641, "Half Shut", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it cannot be destroyed by battle this turn, also its ATK is halved until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
end)
