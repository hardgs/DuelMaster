-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80987696, "Time Machine", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon that monster to the same field it was on, in the same battle position it was in when destroyed.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
