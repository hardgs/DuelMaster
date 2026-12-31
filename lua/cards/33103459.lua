-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33103459, "Performapal Corn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Normal or Special Summoned this turn: You can target 1 other \"Performapal\" monster you control with 1000 or less ATK; change both it and this card, that you control, from face-up Attack Position to Defense Position, and if you do, add 1 \"Odd-Eyes\" monster fro",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "performapal" }, kind = "monster", atkMax = 1000, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "odd-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "During your opponent's turn: You can banish 1 \"Performapal\" monster, except \"Performapal Corn\", and this card from your Graveyard; gain 500 LP (this is a Quick Effect).",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
