-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31755044, "Zoodiac Whiptail", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Banish that opponent's monster.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Beast-Warrior", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
