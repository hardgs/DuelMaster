-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20457551, "Iron Core Armor", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can send this card to the Graveyard instead.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
