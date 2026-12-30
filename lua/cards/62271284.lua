-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62271284, "Justi-Break", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all monsters on the field, except face-up Attack Position Normal Monsters.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true, pos = "attack", exclude = "face-up attack position normal monsters", isNormal = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
