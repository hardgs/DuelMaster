-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30562585, "ZERO-MAX", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it, and destroy all face-up monsters on the field with ATK lower than the Special Summoned monster's ATK.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
