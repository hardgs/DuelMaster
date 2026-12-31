-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16475472, "Lesser Fiend", function(c)
  c:ignition{
    range = { "monster" },
    description = "(This card is always treated as an \"Archfiend\" card.)\nBanish any monster destroyed by battle with this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
