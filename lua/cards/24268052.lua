-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24268052, "Defense Draw", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your opponent's turn, at damage calculation: Make the battle damage you take from this battle 0, and if you do, draw 1 card.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
