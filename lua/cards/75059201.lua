-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75059201, "F.A. Turbo Charger", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains ATK equal to its Level x 300. Your opponent's monsters whose original Level/Rank is lower than this card's Level cannot target monsters for attacks, except this one. Your opponent cannot target monsters, except this one, with the effects of monsters whose original Level/Rank is lower than this",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
