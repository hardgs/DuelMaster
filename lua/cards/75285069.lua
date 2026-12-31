-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75285069, "Moisture Creature", function(c)
  c:ignition{
    range = { "monster" },
    description = "If you Tribute Summon this monster by Tributing 3 monsters on the field, destroy all Spell and Trap Cards on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
