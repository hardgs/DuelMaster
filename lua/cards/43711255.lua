-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43711255, "Prohibition", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate by declaring 1 card name. Cards with that name, and their effects, cannot be used. Cards already on the field are not affected (including face-down cards).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
