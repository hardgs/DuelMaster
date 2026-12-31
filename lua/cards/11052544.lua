-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11052544, "Saber Slash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy a number of face-up cards on the field equal to the number of face-up Attack Position \"X-Saber\" monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "x-saber" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
