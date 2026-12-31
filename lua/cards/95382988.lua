-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95382988, "Regenesis Commands", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply these effects to all cards your opponent controls in the same column as your \"Regenesis\" monsters.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
