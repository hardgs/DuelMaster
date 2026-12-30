-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50427388, "That Wacky Magic!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy all face-up monsters your opponent controls with DEF less than or equal to the number of Spell Cards you banished x 300.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "banished", filter = { where = "banished", who = "me", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
