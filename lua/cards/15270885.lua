-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15270885, "Toon Goblin Attack Force", function(c)
  c:ignition{
    range = { "monster" },
    description = "If \"Toon World\" on the field is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon Monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
