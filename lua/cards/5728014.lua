-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5728014, "A Rival Appears!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 monster from your hand that has the same Level as the selected monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
