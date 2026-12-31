-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81059524, "Des Volstgalph", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Each time a Normal or Quick-Play Spell Card resolves, this card gains 200 ATK until the end of this turn.",
    stat = { atk = 200 },
  }
end)
