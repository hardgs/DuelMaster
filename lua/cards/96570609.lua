-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96570609, "Ehther the Heavenly Monarch", function(c)
  c:ignition{ range = { "hand" }, description = "You can Tribute Summon this card by Tributing 1 Tribute Summoned monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
