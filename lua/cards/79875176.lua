-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79875176, "Toon Cannon Soldier", function(c)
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
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 monster; inflict 500 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
