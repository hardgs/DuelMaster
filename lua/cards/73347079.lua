-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73347079, "Raidraptor - Force Strix", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 500 ATK and DEF for each Winged Beast monster you control (other than this card).", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 500, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", attribute = "DARK", level = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
