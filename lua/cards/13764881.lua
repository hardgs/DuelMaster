-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13764881, "Chain Resonator", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Resonator\" monster from your Deck, except \"Chain Resonator\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "resonator" }, exclude = "chain resonator" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
