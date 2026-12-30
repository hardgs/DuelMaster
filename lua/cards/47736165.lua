-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47736165, "Crystron Eleskeletus", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Crystron\" monster from your GY or banishment.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "crystron" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
