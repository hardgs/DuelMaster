-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46083380, "Attraffic Control", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    description = "If your opponent controls 3 or more monsters, they cannot declare an attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
