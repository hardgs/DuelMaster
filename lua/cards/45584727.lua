-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45584727, "Valkyrie's Embrace", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, banish that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, pos = "attack", names = { "valkyrie" } } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
