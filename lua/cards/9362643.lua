-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9362643, "The Bright Lights of Raise Moon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Raise Moon\" Xyz Monster from your Extra Deck, and if you do, attach this card to it", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "raise moon" }, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
