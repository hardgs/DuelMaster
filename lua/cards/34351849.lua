-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34351849, "Froggy Forcefield", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up \"Frog\" monster you control, except \"Frog the Jam\", is selected as an attack target. Destroy all Attack Position monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
