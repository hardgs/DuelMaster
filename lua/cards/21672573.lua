-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21672573, "Emperor Sem", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Each time you Tribute Summon a monster, each player can select 1 card from their Graveyard and return it to the top of their Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
