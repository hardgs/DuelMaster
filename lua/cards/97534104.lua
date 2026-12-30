-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97534104, "Mystic Potato", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 DARK monster with 1500 or less ATK from your Deck in Attack Position, except \"Mystic Potato\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "attack", attribute = "DARK", names = { "mystic potato" }, exclude = "mystic potato", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
