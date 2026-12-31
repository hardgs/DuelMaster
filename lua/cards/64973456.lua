-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64973456, "Viper's Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only if all monsters in your Graveyard are Reptile-Type. Select 1 non-Tuner monster in your Graveyard. Special Summon it. Destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
