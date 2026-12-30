-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68833958, "Back-Up Rider", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it gains 1500 ATK until the end of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1500, def = 0, dur = "end_turn" }) end }
end)
