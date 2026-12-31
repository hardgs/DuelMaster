-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50755, "Magician's Circle", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "When a Spellcaster monster declares an attack: Each player Special Summons 1 Spellcaster monster with 2000 or less ATK from their Deck in Attack Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
