-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70612015, "Amazoness Spellcaster - Forbidden Spell Dance", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Amazoness\" monster from your Deck to your hand, except a Level 3 monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "amazoness" }, exclude = "a level 3 monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
