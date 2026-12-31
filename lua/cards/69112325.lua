-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69112325, "Spiritual Forest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each turn, the first face-up Beast, Beast-Warrior, or Plant-Type monster you control that would be destroyed by battle, is not destroyed.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
