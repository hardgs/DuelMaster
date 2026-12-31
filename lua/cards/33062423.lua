-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33062423, "Decode Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Decode Talker\" you control; apply the following effects this turn, depending on the number of monsters it currently points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "decode talker" } } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: That monster gains 500 ATK for each monster it currently points to.", "2+: Monsters destroyed by battle with that monster are banished after damage cal", "3: After damage calculation, if that monster destroys your opponent's monster by" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
