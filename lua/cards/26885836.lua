-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26885836, "Heroic Challenger - War Hammer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can equip the destroyed monster to this card. (You can only equip 1 monster at a time to this card with this effect.) This card gains ATK equal to that equipped monster's ATK.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
