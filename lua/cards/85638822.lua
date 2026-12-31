-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85638822, "Gouki Cage Match", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Place 3 counters on this card. If your \"Gouki\" monster destroys an opponent's monster by battle: Remove 1 counter from this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the end of the Battle Phase, if the last of these counters has been removed this way: You can Special Summon as many \"Gouki\" monsters as possible with different names from your hand and/or Deck, then place 3 counters on this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "gouki" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
