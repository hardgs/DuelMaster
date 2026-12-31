-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19739265, "Sol and Luna", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster you control and 1 monster your opponent controls; apply the following effect on each monster, depending on its battle position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Face-up: Change it to face-down Defense Position.", "Face-down: Change it to face-up Defense Position." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
      end
    end,
  }
end)
