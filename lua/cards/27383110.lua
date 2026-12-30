-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27383110, "Dawn of the Herald", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card from your Graveyard", condition = function(g) return kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
