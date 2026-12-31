-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81994591, "Diamond Core of Koa'ki Meiru", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 \"Koa'ki Meiru\" card from your Deck to your hand, except \"Diamond Core of Koa'ki Meiru\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "koa'ki meiru" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your Graveyard; for the rest of this turn, \"Koa'ki Meiru\" monsters you control cannot be destroyed.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
