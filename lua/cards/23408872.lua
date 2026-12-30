-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23408872, "Tradetoad", function(c)
  c:ignition{ range = { "monster" }, description = "you can Tribute 1 Aqua-Type monster to select 1 \"Frog\" monster in your Graveyard, except \"Frog the Jam\".", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Aqua" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
