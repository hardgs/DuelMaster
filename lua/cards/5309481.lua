-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5309481, "Revived King Ha Des", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Negate the effects of Effect Monsters destroyed by battle with Zombie-Type monsters you control.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
