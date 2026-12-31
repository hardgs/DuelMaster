-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72648810, "Unwavering Bond", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Pendulum Monster's effect, or an effect of a card in the Pendulum Zone: Negate the activation, and if you do, banish that card.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
