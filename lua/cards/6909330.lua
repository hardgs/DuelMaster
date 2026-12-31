-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6909330, "Soul Binding Gate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the Main Phase, if exactly 1 monster with less ATK than your LP is Summoned and you have \"Z-ONE\" in your GY: Destroy that monster, and if you do, take 800 damage, then inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
