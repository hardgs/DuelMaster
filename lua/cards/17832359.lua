-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17832359, "Wonko, Noble Knight of the Forest", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Fairy Tale Prologue: Journey's Dawn\" from your Deck to your hand, or, if \"Fairy Tale Prologue: Journey's Dawn\" is in your field or GY", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fairy tale prologue: journey's dawn" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "you can draw 1 card instead.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
