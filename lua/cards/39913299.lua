-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39913299, "The True Name", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand, then you can add to your hand, or Special Summon, 1 DIVINE monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
