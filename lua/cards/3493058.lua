-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3493058, "Dicephoon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy 1 Spell/Trap on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 1 } } }) end }
end)
