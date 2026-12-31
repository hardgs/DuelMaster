-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86778566, "Impenetrable Attack", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Battle Phase, activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 monster on the field; it cannot be destroyed by battle or by card effec", "You take no battle damage during this Battle Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
    end,
  }
end)
