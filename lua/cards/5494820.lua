-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5494820, "Cyclon Laser", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only equip this card to \"Gradius\". Increase the ATK of \"Gradius\" by 300 points. When the equipped \"Gradius\" attacks with an ATK that is higher than the DEF of a Defense Position monster, inflict the difference as Battle Damage to your opponent's Life Points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
