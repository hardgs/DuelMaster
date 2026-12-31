-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72708264, "Performapal Bot-Eyes Lizard", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Normal or Special Summoned this turn: You can send 1 \"Odd-Eyes\" monster from your Deck to the Graveyard; this card's name becomes the sent monster's original name, until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "odd-eyes" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
