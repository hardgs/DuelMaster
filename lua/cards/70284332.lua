-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70284332, "Tuner's Scheme", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Synchro Monster is Special Summoned to your opponent's side of the field. Take control of that Synchro Monster. Remove it from play when it is destroyed. Destroy this card when that monster is removed from the field.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
