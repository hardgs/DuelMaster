-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4450854, "Qlimate Change", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Add up to 3 face-up \"Qli\" Pendulum Monster Cards from your Extra Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "qli" }, typeInc = "Pendulum", exclude = "extra deck" }, n = { min = 0, max = 3 } }, reveal = true }) end }
end)
