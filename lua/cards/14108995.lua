-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14108995, "Vernusylph Corolla", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All EARTH monsters you control are also treated as \"Vernusylph\" monsters. Once per turn, if you would discard a \"Vernusylph\" monster(s) and 1 card to activate the effect of that \"Vernusylph\" monster in your hand, you can discard only that \"Vernusylph\" monster(s) instead.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "vernusylph" }, kind = "monster" } })
    end,
  }
end)
