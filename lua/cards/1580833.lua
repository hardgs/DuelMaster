-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1580833, "Dinomist Stegosaur", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If another \"Dinomist\" card(s) you control would be destroyed by battle or an opponent's card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If another Pendulum Monster you control battles an opponent's monster, after damage calculation: You can destroy those monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
