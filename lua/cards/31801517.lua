-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31801517, "Number 62: Galaxy-Eyes Prime Photon Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card during your 2nd Standby Phase after activation and double its ATK.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
