-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89914395, "Divine Relic Mjollnir", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it can make a second attack during each Battle Phase this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "aesir" } } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
