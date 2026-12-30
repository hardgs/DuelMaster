-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5370235, "Cyberdark Chimera", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 Spell/Trap;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "power bond" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
