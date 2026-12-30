-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17896384, "Arcane Barrier", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card for each Spell Counter that was on this card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
