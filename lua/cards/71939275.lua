-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71939275, "Spirit Illusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Equip only to a Level 5 or higher Fiend or Zombie monster. When an attack is declared involving the equipped monster and an opponent's monster: You can make that opponent's monster lose ATK equal to the equipped monster's ATK. You can activate 1 of these effects; \u{25cf} Fusion Summon 1 Fusion Monster fro",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Zombie", kind = "monster", levelMin = 5 } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Doppelganger Token\" (Level 5/ATK ?/DEF 0) with the equipped mo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "token", count = 1, name = "Doppelganger", atk = 0, def = 0, level = 5 })
      end
    end,
  }
end)
