-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95920682, "Heroic Gift", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent's Life Points are 2000 or less: Make their Life Points 8000, and if you do, draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
