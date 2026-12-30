-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71108540, "Invincible Demise Lord", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand or GY, and if \"Invincible Demise Lord\" was destroyed by battle this turn, this card's original ATK becomes 3000, also it cannot be destroyed by card effects.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
