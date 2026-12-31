-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95194279, "Dimension Distortion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 removed from play monster and Special Summon it on your side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
