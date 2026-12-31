-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9349094, "Sacred Tree Beast, Hyperyton", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your turn, when you activate a card or effect (Quick Effect): You can target 1 card of the same type (Monster, Spell, or Trap) in your GY; attach it to this card as material.",
    condition = function(g) return g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn, when a card or effect is activated (Quick Effect): You can detach 1 material of the same type (Monster, Spell, or Trap) from this card, and if you do, negate the activation, and if you do that, destroy that card.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
