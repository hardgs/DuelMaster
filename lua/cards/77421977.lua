-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77421977, "A.I. Shadow", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "That monster gains 800 ATK, also all monsters your opponent controls must attack that monster you control, if able.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
