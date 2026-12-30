-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49833312, "Morphtronics, Scramble!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate that attack and Special Summon 1 \"Morphtronic\" monster from your hand.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
