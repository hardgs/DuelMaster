-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98637386, "Goyo Predator", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your side of the field, but any battle damage it inflicts to a player is halved.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
