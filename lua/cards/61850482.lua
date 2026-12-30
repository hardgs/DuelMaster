-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61850482, "Level Modulation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent draws 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "opponent" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "lv" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
