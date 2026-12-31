-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41307269, "Superheavy Samurai Kabuto", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "If your opponent Special Summons a monster(s): You can change as many Attack Position \"Superheavy Samurai\" monsters you control as possible to Defense Position, and if you do, the ones changed by this effect gain 500 DEF until the end of this turn.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "superheavy samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 500 })
    end,
  }
end)
