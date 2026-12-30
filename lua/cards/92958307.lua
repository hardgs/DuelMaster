-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92958307, "Performapal Show Down", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "change those monsters to face-down Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 99 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spell", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
