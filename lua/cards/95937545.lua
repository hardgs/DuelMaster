-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95937545, "Golden Allure Queen", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Allure Queen\" monster from your Deck or GY, and if you do, this card gains 1500 ATK until the end of the next turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "allure queen" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
