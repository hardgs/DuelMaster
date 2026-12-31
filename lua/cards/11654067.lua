-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11654067, "Fire Ejection", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 Pyro monster from your Deck to the GY, then, if you sent a \"Volcanic\" monster to the GY, you can apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Inflict damage to your opponent equal to its Level x 100.", "Special Summon 1 \"Bomb Token\" (Pyro/FIRE/Level 1/ATK 1000/DEF 1000) to your oppo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 100 })
      end
      if opt == 2 then
        kit.op(g, { op = "token", count = 1, name = "Bomb", atk = 0, def = 0, level = 1, attribute = "FIRE" })
      end
    end,
  }
end)
