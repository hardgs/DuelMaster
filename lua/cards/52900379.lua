-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52900379, "Blackwing - Brisote the Tailwind", function(c)
  c:trigger{ range = { "grave" }, description = "Gain 600 LP.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "heal", n = 600, who = "me" }) end }
end)
