-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56051648, "Spider Egg", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack, and if you do, Special Summon 3 \"Spider Tokens\" (Insect/EARTH/Level 1/ATK 100/DEF 100) in Attack Position.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
