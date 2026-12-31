-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73167098, "Aromalilith Magnolia", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 2000 LP; banish cards on the field equal to the number of \"Humid Winds\", \"Dried Winds\", and \"Blessed Winds\" you control.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { names = { "humid winds" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
