-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(122520, "Performapal Sky Pupil", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that opponent's monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
