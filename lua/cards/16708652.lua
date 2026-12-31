-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16708652, "Karakuri Gold Dust", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only during the Battle Phase. Select 2 face-up \"Karakuri\" monsters in Attack Position. Change 1 of the selected monsters to Defense Position, and the other gains ATK equal to the ATK of the monster changed to Defense Position, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
