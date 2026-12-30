-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41940225, "Destruction Swordsman Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can send 1 card from your hand to the Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
