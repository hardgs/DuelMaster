-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80551022, "Mimighoul Slime", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand to your opponent's field in face-down Defense Position, or if your opponent controls more monsters than you do", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card face-up on your field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
