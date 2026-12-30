-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69973414, "Blackwing - Twin Shadow", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Blackwing\" Synchro Monster or \"Black-Winged Dragon\" from your Extra Deck whose Level equals the total Levels of those 2 monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "blackwing" }, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
