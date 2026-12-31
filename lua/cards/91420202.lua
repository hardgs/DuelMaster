-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91420202, "Avendread Savior", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card's name becomes \"Revendread Slayer\" while on the field. You can only use each of the following effects of \"Avendread Savior\" once per turn.\n\u{25cf} You can target 1 \"Vendread\" card in your GY; add it to your hand.\n\u{25cf} During damage calculation, if this card battles an opponent's monster (Quick Effe",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
