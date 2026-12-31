-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42671151, "The Golden Apples", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you take battle damage while you control no monsters: Gain LP equal to the battle damage you took, and if you do, Special Summon 1 \"Malus Token\" (Fiend/DARK/Level 1/ATK ?/DEF ?). Its ATK/DEF are each equal to the amount of LP you gained by this effect.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Malus", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
