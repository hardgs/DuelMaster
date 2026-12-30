-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43694650, "Danger!? Jackalope?", function(c)
  c:ignition{ range = { "monster" }, description = "You can reveal this card in your hand;", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Danger!\" monster from your Deck in Defense Position, except \"Danger!? Jackalope?\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "danger!" }, exclude = "danger!? jackalope?" }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
