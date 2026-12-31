-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68084557, "Power Tool Mecha Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your turn, when an Equip Spell Card(s) is equipped to this card: You can draw 1 card.",
    condition = function(g) return g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 appropriate face-up Equip Card on the field; equip that target to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
