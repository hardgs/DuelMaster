-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17536995, "Heraldry Change", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Heraldic Beast\" monster from your hand, then end the Battle Phase.", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
