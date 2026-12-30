-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11845050, "Right-Hand Shark", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Left-Hand Shark\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "left-hand shark" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle." }
end)
