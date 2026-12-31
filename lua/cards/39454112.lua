-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39454112, "That Six", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a player rolls a die (or dice), you can choose 1 die result, and apply the appropriate effect, based on the result.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
