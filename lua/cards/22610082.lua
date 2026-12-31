-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22610082, "The Mask of Remnants", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle this card into its owner's Deck, OR if this card was put into play by the effect of \"Masked Beast Des Gardius\", this card is treated as an Equip Card. Control of the equipped monster is switched.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
