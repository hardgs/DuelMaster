-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82452993, "Lone Wolf", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only if the 1 and only monster on your side of the field is \"Chu-Ske the Mouse Fighter\", \"Monk Fighter\", or \"Master Monk\". That monster cannot be destroyed as a result of battle, and is unaffected by any of your opponent's monster effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
