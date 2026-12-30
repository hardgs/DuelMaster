-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1224927, "Malevolent Catastrophe", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all Spell and Trap Cards on the field.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
