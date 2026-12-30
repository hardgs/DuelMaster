-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86750474, "Trickstar Foxglove Witch", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent for each card they control.", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Link-2 or lower \"Trickstar\" monster from your Extra Deck", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "trickstar" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
