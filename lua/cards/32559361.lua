-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32559361, "Number C9: Chaos Dyson Sphere", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can inflict 300 damage to your opponent for each Xyz Material attached to this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn: You can detach any number of Xyz Materials from this card; inflic" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 800, who = "opponent" })
      end
    end,
  }
end)
