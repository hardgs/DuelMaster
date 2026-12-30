-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37663536, "Ancient Gear Megaton Golem", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ultimate Ancient Gear Golem\" from your Extra Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "ultimate ancient gear golem" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
