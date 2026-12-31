-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53586134, "Bubble Blaster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only equip this card to \"Elemental Hero Bubbleman\". Increase the ATK of the equipped monster by 800 points. If the equipped monster would be destroyed as a result of battle, destroy this card instead, and make the Battle Damage to the controller of the equipped monster 0.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
