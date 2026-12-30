-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40275470, "Jinzo - Energy Shocker", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all Traps your opponent controls (if face-down", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } }) end }
end)
