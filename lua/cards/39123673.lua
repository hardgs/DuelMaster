-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39123673, "Spell Power Attainment", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, negate the effects of that many face-up cards your opponent controls, and if you do that, destroy those cards.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
