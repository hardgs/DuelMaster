-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29307554, "Lineage of Destruction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during a turn in which you destroyed a Defense Position monster your opponent controlled. Select 1 Level 8 monster you control. During this turn, the selected monster can attack twice.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
