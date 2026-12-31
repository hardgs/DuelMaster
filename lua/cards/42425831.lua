-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42425831, "Sealing Ceremony of Raiton", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can return 1 face-up WIND monster you control to the bottom of the Main Deck to target up to 2 cards in your opponent's Graveyard; banish those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
