-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66384688, "Majespecter Orthrus - Nue", function(c)
  c:ignition{ range = { "monster" }, description = "You can add up to 2 face-up \"Majespecter\" Pendulum Monsters from your Extra Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "majespecter" }, typeInc = "Pendulum", exclude = "extra deck" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)
