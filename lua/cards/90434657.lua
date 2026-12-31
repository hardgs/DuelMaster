-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90434657, "Imperial Tombs of Necrovalley", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell Card, Trap Card, or monster effect is activated, while both a \"Gravekeeper's\" monster and \"Necrovalley\" are on the field: Negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
