-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49158617, "Dual Avatar Defeating Evil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Dual Avatar\" monster you control and 1 card your opponent controls; destroy them, then if you destroyed a \"Dual Avatar\" Fusion Monster you control by this effect, you can apply 1 of these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "dual avatar" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card.", "Banish 1 card from your opponent's GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
