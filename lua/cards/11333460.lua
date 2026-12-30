-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11333460, "Carol, the Elegance of Raise Moon", function(c)
  c:trigger{ range = { "monster" }, description = "You can reveal it;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, event = "drawn", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, also you cannot Special Summon from the Extra Deck for the rest of this turn, except LIGHT Xyz Monsters.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
