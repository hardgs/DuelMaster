-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61557074, "Palace of the Elemental Lords", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Elementsaber\" monster from your Deck to your hand, but skip the Battle Phase of your next turn (even if this card leaves the field).", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "elementsaber" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
