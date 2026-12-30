-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52497105, "Berserk Scales", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "it gains 1000 ATK, also it cannot attack your opponent directly for the rest of this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, exclude = "a monster that is attacking directly" } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
