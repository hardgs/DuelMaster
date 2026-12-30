-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36868108, "Armored Glass", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effects of all Equip Cards on the field during the turn this card is activated.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
