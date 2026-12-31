-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72885174, "Slip of Fortune", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent's monster declares an attack targeting a monster. Negate the attack and remove from play the attack target monster until the next Standby Phase.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
