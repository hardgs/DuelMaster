-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43845801, "Neutron Blast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Fusion Summoned \"Blue-Eyes Ultimate Dragon\" you control; this turn, it can make a second and third attack during each Battle Phase, also when it attacks, your opponent's cards and effects cannot be activated until the end of the Damage Step.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "blue-eyes ultimate dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
