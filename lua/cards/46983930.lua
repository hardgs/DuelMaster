-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46983930, "Stars of Raise Moon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Place 1 \"Raise Moon\" card from your Deck on top of your Deck, except \"Stars of Raise Moon\" (each unique card name can only be placed once per turn, by you, by this effect of \"Stars of Raise Moon\"), also for the rest of this turn after this card resolves, neither player can add cards from their Main ",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "raise moon" } }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your GY, then activate 1 of these effects; \u{25cf} Each player draws 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control a Spellcaster \"Raise Moon\" Xyz Monster: Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
