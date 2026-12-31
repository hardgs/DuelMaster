-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29228350, "Dragon Laser", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 \"Trigon\" equipped to a face-up \"Delta Tri\" you control to the Graveyard, and destroy all monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { names = { "trigon", "delta tri" }, faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
