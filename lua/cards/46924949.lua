-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46924949, "Beatraptor", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effects of monsters in the Extra Monster Zones while this card is in the Main Monster Zone.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Beatraptor\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "beatraptor" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
