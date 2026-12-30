-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7563579, "Performage Plushfire", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon this card from your Pendulum Zone", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Performage\" monster from your hand or Deck, except \"Performage Plushfire\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "performage" }, exclude = "performage plushfire" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
