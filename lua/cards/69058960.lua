-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69058960, "Number 13: Embodiment of Crime", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While you control \"Number 31: Embodiment of Punishment\", this card gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card cannot be destroyed by battle or by card effects while it has Xyz Mate", "Your opponent takes any battle damage you would have taken from attacks on this " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
    end,
  }
end)
