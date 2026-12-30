-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72328962, "Fabled Soulkius", function(c)
  c:ignition{ range = { "grave" }, description = "You can send 2 cards from your hand to the GY, except \"Fabled Soulkius\";", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
