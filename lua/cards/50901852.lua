-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50901852, "Gizmek Inaba, the Hopping Hare of Hakuto", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Machine monster whose ATK equals its own DEF from your hand in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", race = "Machine" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
