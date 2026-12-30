-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9659580, "Cubic Karma", function(c)
  c:quick{ range = { "monster" }, description = "Send this card to the Graveyard", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) kit.op(g, { op = "halveLp", who = "opponent" }) end }
  c:activate{ range = { "hand" }, description = "You can banish this card from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "cubic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
