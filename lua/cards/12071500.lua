-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12071500, "Dark Calling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, that must be Special Summoned with \"Dark Fusion\", by banishing the Fusion Materials listed on it from your hand and/or GY. (This is treated as a Fusion Summon with \"Dark Fusion\".)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
