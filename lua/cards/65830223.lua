-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65830223, "Coffin Seller", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 300 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
