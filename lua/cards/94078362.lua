-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94078362, "Teardrop the Rikka Sacred Queen", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach up to 6 materials from this card; send that many Spells/Traps from the field to the GY, then you can Tribute 1 monster on either field.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
