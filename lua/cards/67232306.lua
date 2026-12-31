-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67232306, "Mirror Mail", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When a face-up monster you control is targeted for an attack: Its ATK becomes equal to that of the attacking monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
