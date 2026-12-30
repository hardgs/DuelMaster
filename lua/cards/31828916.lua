-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31828916, "Machina Armored Unit", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 Machine monster from your Deck that has the same Attribute and less ATK than that destroyed monster in the GY.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
