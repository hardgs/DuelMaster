-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62476197, "Achacha Chanbara", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)
