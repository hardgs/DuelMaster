-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25231813, "Silver Wing", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can destroy this card instead.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
