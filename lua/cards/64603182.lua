-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64603182, "Ancient Gear Dark Golem", function(c)
  c:ignition{ range = { "monster" }, description = "You can add up to 2 cards (\"Ancient Gear\" cards and/or \"Geartown\") from your Deck to your hand, except \"Ancient Gear Dark Golem\"", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "ancient gear" }, exclude = "deck" }, n = { min = 0, max = 2 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
