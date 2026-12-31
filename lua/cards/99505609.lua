-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99505609, "Bingo!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Choose 1 monster in a column with cards in all its zones, and destroy as many of those cards as possible, except this card, then each player draws 1 card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY, then activate 1 of these effects; \u{25cf} Destroy 5 monsters in your Main Monster Zone, or 5 cards in your Spell & Trap Zone, then draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 5 monsters in your opponent's Main Monster Zone, or 5 cards in their Spe" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 5, max = 5 } } })
        kit.op(g, { op = "draw", n = 2, who = "opponent" })
      end
    end,
  }
end)
