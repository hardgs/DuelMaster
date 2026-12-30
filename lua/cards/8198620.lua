-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8198620, "Dragonecro Nethersoul Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "That monster's ATK becomes 0, also, if that monster is still face-up on the field, Special Summon 1 \"Dark Soul Token\" (Zombie/DARK/Level ?/ATK ?/DEF 0).", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, mandatory = true, event = "battle_end", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
end)
