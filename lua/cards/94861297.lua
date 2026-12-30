-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94861297, "The Forceful Checkpoint", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Look at your opponent's hand, and if there is a Monster Card", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) kit.op(g, { op = "negateAttack" }) end }
end)
