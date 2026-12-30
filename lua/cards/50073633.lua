-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50073633, "Celtic Mystic", function(c)
  c:ignition{ range = { "monster" }, description = "you can draw 3 cards, then discard 2 cards, also for the rest of this turn, you can only Special Summon once from the Extra Deck.", operation = function(g) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "LIGHT", names = { "light and darkness ritual" }, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
