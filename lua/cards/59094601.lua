-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59094601, "The Revived Sky God", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Slifer the Sky Dragon\" from your GY, then each player draws until they have 6 cards in their hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "slifer the sky dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
