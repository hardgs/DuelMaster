-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29765339, "Watthydra", function(c)
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack your opponent directly." }
  c:trigger{ range = { "monster" }, description = "Add that card to your hand during your 2nd Standby Phase after activating this effect.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
