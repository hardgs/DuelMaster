-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82340056, "Offering to the Immortals", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the attack, and if you do, Special Summon 2 \"Ceremonial Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0), and if you do that", operation = function(g) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "earthbound immortal" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
