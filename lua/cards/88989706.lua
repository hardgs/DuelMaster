-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88989706, "Great Dezard", function(c)
  c:ignition{ range = { "monster" }, description = "negate the activation and effects of all Spell and Trap Cards that target this card and destroy them.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Fushioh Richie\" from your hand or your Deck by Tributing this card during your Main Phase.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "fushioh richie" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
