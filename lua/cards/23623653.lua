-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23623653, "Spiritual Beast Tamer Lara", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ritual Beast\" monster from your Deck, except \"Spiritual Beast Tamer Lara\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", names = { "ritual beast" }, exclude = "spiritual beast tamer lara" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
