-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85541675, "Karakuri Anatomy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Karakuri\" monster's battle position is changed, place 1 Karakuri Counter on this card (max. 2).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Karakuri", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card from the field to the Graveyard to draw 1 card for each Karakuri Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
