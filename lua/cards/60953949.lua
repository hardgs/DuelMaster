-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60953949, "Ancient Gear Box", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 EARTH Machine-Type monster with 500 ATK and/or DEF from your Deck to your hand, except \"Ancient Gear Box\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", attribute = "EARTH", names = { "ancient gear box" }, exclude = "deck", atk = 500 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
