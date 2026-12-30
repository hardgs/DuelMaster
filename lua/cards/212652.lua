-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(212652, "Trap of the Poisonous Scorpion", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy it", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
