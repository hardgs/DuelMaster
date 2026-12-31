-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90019393, "Gem-Knight Alexandrite", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; Special Summon 1 \"Gem-Knight\" Normal Monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gem-knight" }, kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
