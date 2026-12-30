-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34620088, "Gimmick Puppet Shadow Feeler", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your Graveyard in face-up Attack Position", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 1000, who = "me" }) end }
  c:trigger{ range = { "grave" }, description = "banish it instead.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
