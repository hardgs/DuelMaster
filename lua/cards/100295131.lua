-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100295131, "Conviction of the Unchained", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them, then if you destroyed a face-down card", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spell" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 Level 8 \"Unchained\" monster from your Deck", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "unchained" }, level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
