-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74892653, "Stardust Warrior", function(c)
  c:quick{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 8 or lower \"Warrior\" Synchro Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "warrior" }, levelMax = 8, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
