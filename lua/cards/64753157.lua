-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64753157, "Charming Resort Staff", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"SPYRAL Super Agent\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spyral super agent" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
