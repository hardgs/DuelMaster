-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69678646, "Stellarnova Bonds", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card, and if you do, Special Summon 1 \"tellarknight\" or \"Constellar\" monster from your Deck with a different Type from the monsters you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
