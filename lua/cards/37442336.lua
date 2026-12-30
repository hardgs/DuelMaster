-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37442336, "Cosmic Quasar Dragon", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 Dragon Synchro Monster from your Extra Deck that requires 2+ non-Tuner Synchro Monsters as material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", nonTuner = true, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
