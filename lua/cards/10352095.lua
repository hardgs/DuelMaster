-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10352095, "Scroll of Bewitchment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 Attribute. Change the Attribute of the equipped monster to the one you select.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
