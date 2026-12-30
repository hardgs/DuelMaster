-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44843954, "Sweet Dreams, Nemleria", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Nemleria\" monster from your Deck to your hand, then, if you have a face-up \"Dreaming Nemleria\" in your Extra Deck", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "nemleria" } }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
