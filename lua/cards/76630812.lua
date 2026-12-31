-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76630812, "Graceful & Skull Dice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Roll a six-sided die twice, and apply these effects for the rest of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "All monsters you control that mention \"Dark Time Wizard\" gain ATK/DEF equal to t", "All monsters your opponent controls lose ATK/DEF equal to the total x 200. If yo" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
