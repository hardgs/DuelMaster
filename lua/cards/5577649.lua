-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5577649, "Scrap Crash", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all face-up Spell/Trap Cards on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
