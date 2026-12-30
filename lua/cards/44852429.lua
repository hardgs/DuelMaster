-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44852429, "D/D/D Cursed King Siegfried", function(c)
  c:trigger{ range = { "grave" }, description = "Gain 1000 LP for each \"Dark Contract\" card you control.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
end)
