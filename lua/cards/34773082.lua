-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34773082, "Frightfur Patchwork", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Edge Imp\" monster and 1 \"Polymerization\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "edge imp" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
