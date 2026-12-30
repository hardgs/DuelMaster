-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71703785, "Palladium Oracle Mahad", function(c)
  c:trigger{ range = { "monster" }, description = "You can reveal this card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "drawn", who = "me" }) end, event = "drawn", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Dark Magician\" from your hand, Deck, or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
