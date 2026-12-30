-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6544078, "Izanagi", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand by removing from play 1 Spirit monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
