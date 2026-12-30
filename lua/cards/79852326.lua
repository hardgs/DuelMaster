-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79852326, "Zoma the Spirit", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card in Defense Position as an Effect Monster (Zombie/DARK/Level 4/ATK 1800/DEF 500).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
