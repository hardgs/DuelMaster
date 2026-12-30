-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59921227, "Blitzclique Alternator", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add 1 Thunder monster with a different name from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Thunder", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ description = "You can banish this card from your GY;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "blitzclique" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
