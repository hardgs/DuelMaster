-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28346136, "Galaxy-Eyes Cipher X Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon that monster from your Extra Deck, by using this card you control as material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
