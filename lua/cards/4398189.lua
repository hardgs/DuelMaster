-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4398189, "Witch of the White Forest", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"White Forest\" monster from your Deck to your hand, but you cannot Special Summon DARK monsters from the Extra Deck for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "DARK", names = { "white forest" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
