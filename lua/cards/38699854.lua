-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38699854, "Book of Taiyou", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Flip 1 face-down monster on the field into face-up Attack Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
