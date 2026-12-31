-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46089249, "Koa'ki Ring", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand to select 1 face-up monster on the field. Destroy that monster, and both players take 1000 damage.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      g:damage(g.player, 1000)
      g:damage(g.opponent, 1000)
    end,
  }
end)
