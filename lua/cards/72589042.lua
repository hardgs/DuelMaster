-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72589042, "Goddess of Sweet Revenge", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard this card;", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
