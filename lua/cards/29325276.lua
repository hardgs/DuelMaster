-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29325276, "Odd-Eyes Solblaze Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 face-up Pendulum Monster from your Extra Deck, but you cannot Special Summon while you control that face-up monster, except Pendulum Monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, exclude = "pendulum monsters", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "grave" }, description = "Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
