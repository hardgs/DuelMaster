-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12800564, "Master Peace, the True Dracoverlord", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a monster effect in their hand or field and you control this Tribute Summoned card (Quick Effect): You can negate the activation, and if you do, destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
