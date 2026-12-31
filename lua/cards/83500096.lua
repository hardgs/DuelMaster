-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83500096, "Genex Ally Solid", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can send 1 face-up WATER \"Genex\" monster you control to the Graveyard to draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "genex" }, attribute = "WATER", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
