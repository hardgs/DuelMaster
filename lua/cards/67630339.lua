-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67630339, "Confusion Chaff", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent declares a second direct attack during the same Battle Phase. Conduct battle between the attacking monster and the first monster that attacked directly (other effects cannot be activated during this battle).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
