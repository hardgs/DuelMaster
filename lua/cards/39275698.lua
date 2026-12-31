-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39275698, "Harpie's Feather Rest", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 3 \"Harpie Lady\" and/or \"Harpie Lady Sisters\" in your GY; shuffle them into the Deck, then draw 1 card. If you controlled a Level 5 or higher \"Harpie\" monster when you activated this effect, draw 2 cards instead. For the rest of this turn after this card resolves, you cannot Special Summon mon",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "harpie lady", "harpie lady sisters" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
