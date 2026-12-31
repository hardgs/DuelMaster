-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20374520, "Begone, Knave!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a monster inflicts battle damage to a player: Return that monster to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
