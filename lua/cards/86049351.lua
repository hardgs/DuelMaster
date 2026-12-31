-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86049351, "Last Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When an attack is declared involving a \"Battlin' Boxer\" monster you control and an opponent's monster: Negate the attack, and if you do, send that monster you control to the Graveyard, then 1 \"Battlin' Boxer\" monster you control (in Attack Position, if you declared the attack) gains ATK equal to the",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
