-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86197239, "Infernity Mirage", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned from the Graveyard. If you have no cards in your hand, you can Tribute this card to select 2 \"Infernity\" monsters in your Graveyard. Special Summon those monsters.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
