-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39468724, "Nekroz of Areadbhair", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned, without using any Level 10 monsters. You can only use each of these effects of \"Nekroz of Areadbhair\" once per turn.\n\u{25cf} You can discard this card; Tribute up to 2 \"Nekroz\" monsters from your hand and/or field, an",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "nekroz" }, kind = "monster" }, n = { min = 1, max = 2 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "nekroz" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
