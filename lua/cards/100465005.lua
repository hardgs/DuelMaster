-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100465005, "Cyber Thuban", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Machine \"Cyber\" monster from your Deck to your hand, except \"Cyber Thuban\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", names = { "cyber" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects when you Special Summon a Level 10 LIGHT Machine monster(s) this turn." }
end)
