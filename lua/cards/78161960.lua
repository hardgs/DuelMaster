-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78161960, "Reject Reborn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "End the Battle Phase", condition = function(g) return kit.check_cond(g, { t = "attack", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:activate{ description = "you can Special Summon 1 Tuner and 1 Synchro Monster from your Graveyard, but they have their effects negated.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", typeInc = "Tuner", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
