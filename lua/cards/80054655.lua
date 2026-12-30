-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80054655, "Crossroad Sonic Chick", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your GY (if it was there when the monster was sent) or hand (even if not), but banish it when it leaves the field, then if \"Junk Warrior\" or a monster that mentions it (except this card) is on the field", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
