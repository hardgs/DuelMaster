-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21831848, "Gagagadraw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 3 \"Gagaga\" monsters from your Graveyard; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { names = { "gagaga" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
