-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70245411, "Toy Vendor", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Edge Imp Sabres\" or 1 \"Fluffal\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "edge imp sabres" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
