-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45305419, "Symbol of Heritage", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy the equipped monster.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
end)
