-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65541655, "Red Nova Dragon - Burning Soul", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by card effects." }
  c:ignition{ range = { "monster" }, description = "You can add 1 card from your GY to your hand, and if you do, this card gains 2000 ATK.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
