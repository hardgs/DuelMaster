-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1487805, "Cosmic Slicer Zer'oll", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 card from your Deck to your hand that has an effect that places A-Counter(s).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
