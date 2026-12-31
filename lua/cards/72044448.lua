-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72044448, "Photon Stream of Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control a \"Galaxy-Eyes\" monster: Target 1 card on the field; banish that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
