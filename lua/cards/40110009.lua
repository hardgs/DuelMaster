-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40110009, "Dragonmaid Changeover", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add this card to your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "dragonmaid" } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
