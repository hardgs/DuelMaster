-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7625614, "Raregold Armor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "As long as you control the monster equipped with this card, your opponent cannot attack other monsters other than the equipped monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
