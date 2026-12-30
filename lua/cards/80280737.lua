-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80280737, "Assault Mode Activate", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 Synchro Monster;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "attack", names = { "/assault mode" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
