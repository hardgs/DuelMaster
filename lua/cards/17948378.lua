-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17948378, "Jurrac Dino", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once during each player's End Phase, if this card destroyed an opponent's monster by battle this turn, you can Tribute 1 \"Jurrac\" monster to draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "jurrac" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
