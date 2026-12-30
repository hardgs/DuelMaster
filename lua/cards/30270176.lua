-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30270176, "Crimson Nova the Dark Cubic Lord", function(c)
  c:ignition{ range = { "monster" }, description = "this card can make a second attack during this Battle Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) end }
end)
