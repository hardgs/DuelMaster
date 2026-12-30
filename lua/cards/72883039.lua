-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72883039, "Infinite Light", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon up to 1 \"Timelord\" monster each from your hand, Deck, and GY, with different names, ignoring their Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "timelord" } }, n = { min = 0, max = 1 } }, pos = "attack" }) end }
end)
