-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98452268, "Odd-Eyes Rebellion Dragon Overlord", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon this card from your Pendulum Zone, then Special Summon from your Extra Deck, 1 \"Rebellion\" or \"The Phantom Knights\" monster, using this card as material (this is treated as an Xyz Summon)", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
