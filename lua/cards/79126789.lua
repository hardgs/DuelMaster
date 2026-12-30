-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79126789, "Broww, Huntsman of Dark World", function(c)
  c:trigger{ range = { "grave" }, description = "Draw 1 card, plus another card if this card was discarded from your hand to your Graveyard by an opponent's card effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "discard" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
