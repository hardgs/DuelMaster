-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25908748, "Tri-Brigade Stand-Off", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Tri-Brigade\" monster from your Deck to your hand with a different original Type than that monster sent to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "tri-brigade" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
