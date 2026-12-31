-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95816395, "Dogu", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During the End Phase, if this card is in the Graveyard because it was sent there by an opponent's card effect this turn while in your possession: You can add, from your Deck to your hand, 1 monster with a different Level from the monsters you control and the monsters in your Graveyard. You can only ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
