-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37806313, "Caravan of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can select 2 \"Ice Barrier\" monsters in your Graveyard. Return the selected monsters to the Deck and each player draws 1 card.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
