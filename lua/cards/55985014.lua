-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55985014, "Miracle Kids", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "that target loses 400 ATK for each \"Hero Kid\" in your Graveyard, until the End Phase.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -400, def = 0, dur = "end_turn" }) end }
end)
