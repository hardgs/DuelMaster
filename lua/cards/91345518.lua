-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91345518, "The Agent of Judgment - Saturn", function(c)
  c:ignition{
    range = { "monster" },
    description = "While your Life Points are higher than your opponent's, you can Tribute this card to inflict damage to your opponent equal to the difference.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
