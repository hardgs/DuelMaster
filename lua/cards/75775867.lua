-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75775867, "Morphtronic Slingen", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} While in Attack Position: Once per turn, you can Tribute 1 \"Morphtronic\" monster, except \"Morphtronic Slingen\", to destroy 1 card on the field.\n\u{25cf} While in Defense Position: If this card would be destroyed, you can destroy another \"Morphtronic\" monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "morphtronic" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
