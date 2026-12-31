-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38049934, "Dustflame Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish all \"Laval\" monsters from your Graveyard; destroy any number of cards on the field, up to the number of monsters banished for this card's activation.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
