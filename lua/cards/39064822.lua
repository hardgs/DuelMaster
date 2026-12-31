-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39064822, "Knightmare Goblin", function(c)
  c:ignition{
    range = { "hand" },
    description = "2 monsters with different names\nIf this card is Link Summoned during your turn: You can discard 1 card; if this card was co-linked when this effect was activated, you can draw 1 card, also, during your Main Phase this turn, you can Normal Summon 1 monster from your hand to your zone this card points",
    condition = function(g) return g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
