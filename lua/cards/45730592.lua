-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45730592, "Adamancipator Resonance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a monster effect is activated, while you control an \"Adamancipator\" Synchro Monster: Negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
