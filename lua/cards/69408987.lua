-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69408987, "Spider Web", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It cannot change its battle position until the End Phase of its controller's next turn, while this card remains on the field.", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_change_position", dur = "end_turn" }) end }
end)
