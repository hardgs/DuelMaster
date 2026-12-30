-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94979322, "Dark Flare Swordsman", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, also you cannot declare attacks for the rest of this turn, except with Warrior monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "flame swordsman" }, exclude = "a level 6 monster", level = 6 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
