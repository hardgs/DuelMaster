-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23212990, "Six Strike - Thunder Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove 1 Bushido Counter from your side of the field to activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 monster your opponent controls; destroy that target.", "Target 1 card your opponent controls; return that target to the hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "monster", who = "opponent", filter = { kind = "monster" } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "field", who = "opponent", filter = {} } })
      end
    end,
  }
end)
