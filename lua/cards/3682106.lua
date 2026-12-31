-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3682106, "Double Snare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy 1 face-up card on the field that has an effect that negates Trap Cards' effects.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
