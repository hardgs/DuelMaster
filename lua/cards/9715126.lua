-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9715126, "Boot-Up Order - Gear Force", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When either player's monster declares an attack and all monsters you control are face-up Machine monsters (min. 1): Destroy Attack Position monsters your opponent controls, up to the number of Machine monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
