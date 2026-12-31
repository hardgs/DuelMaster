-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41458579, "Musakani Magatama", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card, or monster effect, that destroys a card(s), while you control a \"Six Samurai\" monster: Negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
