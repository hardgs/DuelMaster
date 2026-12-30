-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70546737, "Umbral Horror Will o' the Wisp", function(c)
  c:trigger{ range = { "grave" }, description = "Destroy the monster that destroyed this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
