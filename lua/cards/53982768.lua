-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53982768, "Dark Ruler Ha Des", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Special Summoned from the GY. Negate the effects of monsters destroyed by battle with Fiend monsters you control.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
