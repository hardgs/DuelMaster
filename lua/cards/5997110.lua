-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5997110, "D/D Count Surveyor", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"D/D\" monster with 0 ATK or DEF from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "d/d" }, atk = 0, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
