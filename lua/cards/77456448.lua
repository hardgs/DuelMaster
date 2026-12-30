-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77456448, "Spell Shattering Sword", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy all face-up Spells your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
