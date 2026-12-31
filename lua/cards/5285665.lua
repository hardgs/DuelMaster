-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5285665, "Elemental HERO Neo Bubbleman", function(c)
  c:ignition{
    range = { "monster" },
    description = "Destroy an opponent's monster that battles this card at the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
