-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18969888, "Sangenpai Transcendent Dragion", function(c)
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects during the Battle Phase." }
  c:ignition{ range = { "monster" }, description = "You can change all monsters on the field to Attack Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", pos = "attack" }, n = { min = 1, max = 99, all = true } }, pos = "attack" }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
