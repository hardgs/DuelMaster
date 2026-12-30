-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27415516, "Stream, Dragon Ruler of Droplets", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Tidal, Dragon Ruler of Waterfalls\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "tidal, dragon ruler of waterfalls" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
