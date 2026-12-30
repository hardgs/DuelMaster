-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79086452, "Gimmick Puppet Bisque Doll", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by discarding 1 \"Gimmick Puppet\" monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
