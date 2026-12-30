-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70427670, "Predaplant Bufolicula", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 face-up DARK Pendulum Monster from your Extra Deck to your hand, except \"Predaplant Bufolicula\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, attribute = "DARK", names = { "predaplant bufolicula" }, exclude = "extra deck", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
