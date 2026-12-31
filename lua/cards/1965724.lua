-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1965724, "Mokey Mokey Smackdown", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While a face-up \"Mokey Mokey\" is on your side of the field, if a Fairy-Type monster on your side of the field is destroyed, the ATK of each \"Mokey Mokey\" on your side of the field becomes 3000 until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
