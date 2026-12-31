-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80168720, "Darkness Approaches", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 2 cards from your hand. Select 1 face-up monster and change it to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
