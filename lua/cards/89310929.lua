-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89310929, "Mist Valley Thunder Lord", function(c)
  c:ignition{ range = { "monster" }, description = "Return it to the hand, and this card gains 500 ATK until the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
