-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8785161, "Raidraptor - Wild Vulture", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase, if this card was Normal or Special Summoned this turn: You can Tribute this card; Special Summon 2 \"Raidraptor\" monsters from your hand and/or Graveyard whose total Levels equal 6.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "raidraptor" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
