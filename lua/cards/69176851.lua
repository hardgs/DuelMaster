-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69176851, "Miasma Necromancer", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 5 or higher DARK Spellcaster monster from your GY to your hand, but you cannot activate cards, or the effects of cards, with its name for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK", levelMin = 5, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
