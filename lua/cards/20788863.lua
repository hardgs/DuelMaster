-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20788863, "Salamangreat Gift", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can discard 1 \"Salamangreat\" monster; send 1 \"Salamangreat\" monster from your Deck to the GY, then draw 1 card. If you control a \"Salamangreat\" Link Monster that was Link Summoned using a monster with its same name as material: You can discard 1 \"Salamangreat\" monster; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "salamangreat" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "salamangreat" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
