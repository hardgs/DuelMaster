-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65703851, "Debunk", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a monster effect is activated in the hand or GY: Negate the activation, and if you do, banish it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
