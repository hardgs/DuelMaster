-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70597485, "Materiactor Gigaboros", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; attach 1 \"Materiactor\" monster from your Deck to this card as material.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
