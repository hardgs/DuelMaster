-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18654201, "Criosphinx", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When a monster is returned from the field to the owner's hand, the owner of the returned monster selects and sends 1 card in their hand to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
