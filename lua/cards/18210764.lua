-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18210764, "Pendulumucho", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 face-up Level 1 Pendulum Monster from your Extra Deck, except \"Pendulumucho\", but banish it when it leaves the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, names = { "pendulumucho" }, exclude = "pendulumucho", level = 1, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
