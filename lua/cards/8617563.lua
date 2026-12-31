-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8617563, "Raidraptor - Brave Strix", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; Set 1 \"Raidraptor\" Spell/Trap from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "raidraptor" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card has a Winged Beast monster as material: You can detach 1 material from this card; add 1 \"Rank-Up-Magic\" Spell from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rank-up-magic" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
