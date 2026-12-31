-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17008760, "Materiactor Annulus", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Detach 1 Xyz Material from a monster you control, then if the detached material was sent to your GY, you can Set that card to your field.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
