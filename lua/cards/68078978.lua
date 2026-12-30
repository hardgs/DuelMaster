-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68078978, "Fortune Fairy Chee", function(c)
  c:trigger{ range = { "monster" }, description = "You can reveal it;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, event = "drawn", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
