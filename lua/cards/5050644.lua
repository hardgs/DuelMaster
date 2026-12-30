-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5050644, "Aroma Garden", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can gain 500 LP, also all monsters you control gain 500 ATK and DEF until the end of your opponent's next turn (even if this card leaves the field).", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:trigger{ range = { "spell" }, description = "Gain 1000 LP.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
