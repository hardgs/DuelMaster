-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32619583, "Sillva, Warlord of Dark World", function(c)
  c:trigger{ range = { "grave" }, description = "Special Summon it from the Graveyard, then, if this card was discarded from your hand to your Graveyard by an opponent's card effect", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "discard" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
