-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73881652, "Zoodiac Combo", function(c)
  c:quick{ range = { "monster" }, description = "You can banish this card from your Graveyard", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "zoodiac" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
