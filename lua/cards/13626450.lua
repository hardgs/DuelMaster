-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13626450, "Malice Dispersion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card from your hand. Destroy all face-up Continuous Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap", isContinuous = true, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
