-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96404912, "Recall", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a monster effect: Your opponent draws 1 card, also negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
