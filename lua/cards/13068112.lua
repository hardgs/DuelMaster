-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13068112, "Angelechy Strategy Score", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Angelechy\" Spell/Trap from your Deck to your hand, except \"Angelechy Strategy Score\", also for the rest of this turn after this card resolves, you cannot Special Summon from the Extra Deck, except LIGHT or DARK Synchro Monsters.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "LIGHT", names = { "angelechy" }, exclude = "deck", isSynchro = true }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "You can banish it;", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
