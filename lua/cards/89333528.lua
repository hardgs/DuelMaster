-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89333528, "Genex Gaia", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy 1 \"Genex Controller\" monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "genex controller" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
