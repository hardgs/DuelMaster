-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68250822, "Spright Double Cross", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster on the field or in either GY, then activate 1 of these appropriate effects; \u{25cf} Attach the targeted monster to 1 Rank 2 monster you control as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Place the targeted monster your opponent controls in your zone your Link-2 monst", "Special Summon the targeted monster from either GY to your zone your Link-2 mons" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
