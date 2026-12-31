-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17626381, "Supply Squad", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster(s) you control is destroyed by battle or card effect: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
