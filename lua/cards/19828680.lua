-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19828680, "Contract with the Void", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 \"Infernity\" monster or 1 Level 8 DARK Dragon Synchro Monster from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", attribute = "DARK", names = { "infernity" }, level = 8, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
