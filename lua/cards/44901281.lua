-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44901281, "Saber Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only while you control a face-up \"X-Saber\" monster. Negate the Summon of a monster, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
