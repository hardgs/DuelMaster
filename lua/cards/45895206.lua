-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45895206, "Dark-Piercing Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Flip all face-down monsters on your opponent's side of the field face-up.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
