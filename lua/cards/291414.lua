-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(291414, "Converging Wills Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "You can reveal it;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, event = "drawn", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 1 Dragon monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
