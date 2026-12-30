-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1225009, "Arianna the Labrynth Servant", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Labrynth\" card from your Deck to your hand, except \"Arianna the Labrynth Servant\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "labrynth" }, exclude = "arianna the labrynth servant" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
