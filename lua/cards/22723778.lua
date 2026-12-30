-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22723778, "Clorless, Chaos King of Dark World", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all cards your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
  c:quick{ range = { "monster" }, description = "discard 1 card", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
