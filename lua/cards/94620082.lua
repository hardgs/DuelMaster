-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94620082, "Salamangreat Foxy", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon this card", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) and kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
