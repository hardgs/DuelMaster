-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75392615, "Mind Haxorz", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 500 Life Points. Look at your opponent's hand and all Set cards on their side of the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
