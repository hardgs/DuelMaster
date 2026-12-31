-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73192600, "World Legacy Cliffhanger", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an attack is declared involving 2 Link Monsters: Shuffle all monsters on the field and in the GYs into the Decks. For the rest of this turn after this card resolves, neither player can Link Summon.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
