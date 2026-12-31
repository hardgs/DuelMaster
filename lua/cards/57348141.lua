-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57348141, "Twilight Eraser", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control 2 or more \"Lightsworn\" monsters with the same Type but different names: Banish 2 \"Lightsworn\" monsters from your GY, then target 2 cards on the field; banish them.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { names = { "lightsworn" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If this card is sent from the Deck to the GY by a \"Lightsworn\" monster's effect: You can Special Summon 1 \"Lightsworn\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "lightsworn" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
