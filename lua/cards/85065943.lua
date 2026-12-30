-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85065943, "Saint Azamina", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 9 or lower \"Azamina\" monster from your Deck or Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "azamina" }, levelMax = 9 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
