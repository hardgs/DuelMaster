-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55204071, "Gimmick Puppet Nightmare", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by Tributing 1 face-up Xyz Monster you control.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Gimmick Puppet Nightmare\" from your hand or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gimmick puppet nightmare" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
