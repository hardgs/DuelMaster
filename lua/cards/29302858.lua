-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29302858, "Vanquish Soul Razen", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 non-Warrior \"Vanquish Soul\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vanquish soul" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by card effects this turn." }
end)
