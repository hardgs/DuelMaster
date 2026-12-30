-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37129797, "Vampire Sucker", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it to your opponent's field in Defense Position, but it becomes a Zombie monster.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
