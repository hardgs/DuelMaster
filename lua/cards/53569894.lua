-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53569894, "Pyramid of Light", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this face-up card is removed from your side of the field, destroy \"Andro Sphinx\" and \"Sphinx Teleia\" on your side of the field and remove them from play.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "andro sphinx", "sphinx teleia" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
