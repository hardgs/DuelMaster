-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72150572, "Anti-Fusion Device", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy 1 face-up Fusion Monster on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isFusion = true, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
