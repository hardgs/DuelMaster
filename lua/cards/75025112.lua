-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75025112, "Free-Range Monsters", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Main Phase: Immediately after this effect resolves, Normal Summon/Set 1 monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
