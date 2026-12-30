-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73714736, "Flame Swordsrealm", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate cards or effects when you Normal Summon a FIRE Warrior monster.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Flame Swordsman\" from your Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "flame swordsman" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
