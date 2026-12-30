-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49306994, "White Veil", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can destroy all Spell and Trap Cards your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
