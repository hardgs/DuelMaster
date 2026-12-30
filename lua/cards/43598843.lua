-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43598843, "Gimmick Puppet Terror Baby", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon it in Defense Position.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "gimmick puppet" }, exclude = "gimmick puppet terror baby" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "your opponent cannot activate cards or effects in response to the activation of your \"Gimmick Puppet\" monster effects this turn." }
end)
