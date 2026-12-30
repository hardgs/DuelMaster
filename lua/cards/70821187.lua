-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70821187, "Regenerating Mummy", function(c)
  c:trigger{ range = { "grave" }, description = "Return this card to the hand.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
