-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36586443, "Elemental Recharge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Gain 1000 Life Points for each face-up \"Elemental HERO\" monster you control.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 1000, who = "me" })
    end,
  }
end)
