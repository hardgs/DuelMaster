-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20455229, "Firewall Defenser", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Firewall\" monster from your Deck, except \"Firewall Defenser\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "firewall" }, exclude = "firewall defenser" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
