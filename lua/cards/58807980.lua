-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58807980, "Monoceros", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you Synchro Summon using this card and a Beast-Type Tuner monster as the Synchro Material Monsters, you can select 1 Beast-Type Tuner monster used for the Synchro Summon and Special Summon it from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
