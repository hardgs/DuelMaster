-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88205593, "Wattcobra", function(c)
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack your opponent directly." }
  c:trigger{ range = { "monster" }, description = "Add 1 \"Watt\" monster from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "watt" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
