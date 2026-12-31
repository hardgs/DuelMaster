-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15590355, "Libromancer Realized", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Libromancer\" Ritual Monster in your hand: Special Summon 1 \"Fire Token\" (Cyberse/FIRE/ATK 0/DEF 0) with the same Level as the revealed monster. While you control that Token, you cannot Special Summon monsters, except \"Libromancer\" monsters.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Fire", atk = 0, def = 0, level = 1, attribute = "FIRE" })
    end,
  }
end)
