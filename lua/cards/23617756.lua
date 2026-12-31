-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23617756, "Exxod Fires of Rage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as an \"Exodd\" and \"Obliterate!!!\" card.)\nIf you control a Level 10 or higher \"Exodia\" monster: Destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there: You can banish it, then activate 1 of these effects; \u{25cf} Add 1 \"Forbidden One\" monster from your Deck or GY to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Shuffle up to 5 \"Forbidden One\" monsters from your GY and/or banishment into the" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = { names = { "forbidden one" }, kind = "monster" }, n = { min = 1, max = 5 } }, pos = "shuffle" })
      end
    end,
  }
end)
