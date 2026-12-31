-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52340444, "Sky Striker Mecha - Hornet Drones", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control no monsters in your Main Monster Zone: Special Summon 1 \"Sky Striker Ace Token\" (Warrior/DARK/Level 1/ATK 0/DEF 0) in Defense Position, which cannot be Tributed, and if you have 3 or more Spells in your GY when this effect resolves, the Token's ATK/DEF become 1500 instead.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Sky Striker Ace", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "def", value = 1500 })
    end,
  }
end)
