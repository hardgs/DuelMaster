-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6836211, "The Great Emperor Penguin", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; Special Summon up to 2 \"Penguin\" monsters from your Deck, except \"The Great Emperor Penguin\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "penguin" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
