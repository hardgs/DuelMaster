-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79323590, "Chain Energy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player must pay 500 Life Points per card to Normal Summon, Special Summon, Set or activate cards from his/her respective hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
