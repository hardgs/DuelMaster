-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28486799, "Backup Squad", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time you take 1000 or more damage by your opponent's card effect or their monster's attack: Draw 1 card for every 1000 damage you took.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
