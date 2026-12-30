-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53971455, "Despian Luluwalilith", function(c)
  c:ignition{ range = { "monster" }, description = "you can negate the effects of 1 face-up card on the field, until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 LIGHT Spellcaster monster from your hand or Deck whose ATK equals its own DEF.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Spellcaster", attribute = "LIGHT" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
