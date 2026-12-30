-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65100616, "Link Infra-Flier", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) to your zone a Link Monster points to.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
