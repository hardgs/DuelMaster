-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91188343, "The Agent of Mystery - Earth", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 \"The Agent\" monster from your Deck to your hand, except \"The Agent of Mystery - Earth\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "EARTH", names = { "the agent" }, exclude = "the agent of mystery - earth" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
