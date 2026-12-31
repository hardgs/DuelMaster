-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55117418, "Nega-Ton Corepanel", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only if you control a face-up \"Koa'ki Meiru\" monster and have \"Iron Core of Koa'ki Meiru\" in your Graveyard. Negate the activation of an Effect Monster's effect, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
