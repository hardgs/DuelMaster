-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13685271, "Treaty on Uniform Nomenclature", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy all Spell/Trap Cards your opponent controls.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", faceUp = true, exclude = "tokens", isToken = true }, n = { min = 2, max = 99, minOnly = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
