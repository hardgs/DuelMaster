-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25554552, "Rokket Loader", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 7 DARK Dragon monster from your Deck to your hand, also you cannot Special Summon from the Extra Deck for the rest of this turn, except DARK monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", attribute = "DARK", exclude = "deck", level = 7 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
