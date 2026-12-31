-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99788587, "Blasting Fuse", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when all zones of this card's column are occupied. Destroy all cards in this column.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
