-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1200843, "Mirror of Yata", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card instead.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
