-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88288421, "Field Power Bonus", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effects of all face-up monsters currently on the field, also their ATK/DEF become their original ATK/DEF.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
