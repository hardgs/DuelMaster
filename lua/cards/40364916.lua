-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40364916, "Shiranui Style Solemnity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish 1 Zombie monster from your GY; the Normal and Special Summons of your Zom", "Target 1 Zombie monster you control; banish it, then you can send 1 Zombie monst" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "me", filter = { race = "Zombie", kind = "monster" } } })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", def = 0 }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
