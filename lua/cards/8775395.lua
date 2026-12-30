-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8775395, "Evil Eyes Unleashed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Evil Eye\" Equip Spell from your Deck to your hand, but for the rest of this turn, each time you activate a non-\"Evil Eye\" card or effect, you lose 500 LP.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evil eye" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
