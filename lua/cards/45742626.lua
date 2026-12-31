-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45742626, "Pilgrim Reaper", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; each player sends the top 5 cards from their Deck to the GY (or their entire Deck, if less than 5).",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
