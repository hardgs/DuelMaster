-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14934922, "Salamangreat Rage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 \"Salamangreat\" monster from your hand or face-up field to the GY, then ta", "Target 1 \"Salamangreat\" Link Monster you control that was Link Summoned using a " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "salamangreat" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
