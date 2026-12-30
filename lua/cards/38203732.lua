-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38203732, "Pendulum Paradox", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 2 face-up Pendulum Monsters with the same Pendulum Scale, but different names, from your Extra Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, typeInc = "Pendulum", exclude = "extra deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
