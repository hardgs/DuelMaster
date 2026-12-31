-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56673480, "Contract with Don Thousand", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When this card is activated: Both players lose 1000 LP, and if they do, each draws 1 card. All cards that are drawn while this card's effect is applied must remain revealed. While a player's Spell Card in their hand is revealed by this effect, that player cannot Normal Summon/Set monsters. You can o",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
