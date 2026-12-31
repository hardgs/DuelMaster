-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13529466, "Invoked Caliga", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a player's monster effect attempts to activate, none of that player's monsters can activate their effects for the rest of this turn while this card is face-up on the field. Each player can attack with only 1 monster during each Battle Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
