-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74218258, "The Weather Rainbowed Canvas", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card;", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "the weather" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
