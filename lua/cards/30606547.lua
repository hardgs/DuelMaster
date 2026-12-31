-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30606547, "The Dark Door", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Only 1 monster can attack during each Battle Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
