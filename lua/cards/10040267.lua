-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10040267, "Fossil Machine Skull Buggy", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 600 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fossil fusion" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
