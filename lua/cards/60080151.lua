-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60080151, "Memory of an Adversary", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, banish that monster.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
