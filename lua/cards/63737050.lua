-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63737050, "Ryu Okami", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If your opponent Special Summons a monster(s): Your opponent sends 1 card from their Extra Deck to the Graveyard.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
