-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82593786, "Bacon Saver", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish this card from your Graveyard;", limit = { count = 1, per = "duel", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
