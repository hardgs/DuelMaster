-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24940422, "Sekka's Light", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards, also, for the rest of this Duel after you activate this card, you cannot activate Spell/Trap Cards or effects, except \"Sekka's Light\".", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
