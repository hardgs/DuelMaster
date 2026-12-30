-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64605089, "Swordsman of Revealing Light", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand, then if this card's DEF is higher than the attacking monster's ATK", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
