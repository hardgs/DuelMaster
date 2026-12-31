-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64815084, "Evo-Branch", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Reptile-Type monster you control; destroy it and Special Summon 1 \"Evoltile\" monster in face-down Defense Position from your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Reptile", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
