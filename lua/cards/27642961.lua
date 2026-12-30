-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27642961, "SPYRAL MISSION - Assault", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card during your 3rd End Phase after activation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:activate{ range = { "hand" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can banish this card from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "spyral" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
