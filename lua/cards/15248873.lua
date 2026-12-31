-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15248873, "Pop-Up", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "activated",
    description = "If your opponent controls a card in their Field Zone and you do not: Activate 1 Field Spell Card from your Deck. You can only activate 1 \"Pop-Up\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
