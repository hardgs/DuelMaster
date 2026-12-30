-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6589707, "Terrors in the Hidden City", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it in face-down Defense Position.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
