-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91135480, "Time Thief Double Barrel", function(c)
  c:continuous{ stat = { atk = 400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 400 ATK." }
  c:ignition{ range = { "monster" }, description = "Negate the effects of 1 Effect Monster on the field until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
