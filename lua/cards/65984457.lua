-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65984457, "Gladiator Beast Torax", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of a \"Gladiator Beast\" monster, at the end of any Battle Phase that this card attacked or was attacked, you can return it to the Deck to draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
