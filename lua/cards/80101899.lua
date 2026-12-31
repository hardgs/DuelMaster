-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80101899, "Trap Trick", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 Normal Trap from your Deck, except \"Trap Trick\", and Set 1 card with the same name directly from your Deck, also it can be activated this turn.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
