-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5380979, "Welcome Labrynth", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Labrynth\" monster from your Deck, also until the end of the next turn after this card resolves, you cannot Special Summon monsters from the Deck or Extra Deck, except Fiend monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Fiend", names = { "labrynth" }, exclude = "fiend monsters" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
