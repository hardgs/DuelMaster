-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12163590, "Dragonmaid Cehrmba", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard this card;", cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { " dragonmaid " }, exclude = "dragonmaid cehrmba" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can return this card to the hand , and if you do, Special Summon 1 Level 4 or lower \"Dragonmaid\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
