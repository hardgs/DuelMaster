-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34471458, "Fortune Lady Light", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Fortune Lady\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fortune lady" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
