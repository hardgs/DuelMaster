-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64184058, "Destiny HERO - Decider", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"HERO\" monster from your GY to your hand during the End Phase of this turn.", limit = { count = 1, per = "duel", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "hero" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "Return this card to your hand, and if you do, make that effect damage to you 0.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
