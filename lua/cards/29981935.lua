-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29981935, "Bujin Torifune", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon 2 \"Bujin\" monsters of 2 different Types from the Deck in Defense Position, except \"Bujin Torifune\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "bujin" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
