-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31863912, "Dice-nied", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time your opponent Special Summons a monster(s): Roll a six-sided die, and return all of those Summoned monster(s) to the hand with a current Level that's the same as the result.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
