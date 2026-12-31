-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42562690, "Performapal Skeeter Skimmer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this face-up Attack Position card is targeted for an attack: You can change this card to face-up Defense Position, and if you do, negate that attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
