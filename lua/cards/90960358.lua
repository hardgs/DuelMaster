-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90960358, "Toon Dark Magician Girl", function(c)
  c:ignition{
    range = { "monster" },
    description = "If \"Toon World\" on the field is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
