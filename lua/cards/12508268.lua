-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12508268, "Future Drive", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Utopic Future\" Xyz Monster you control; apply the following effect(s) to that monster you control for the rest of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopic future" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "It can attack all monsters your opponent controls once each.", "If it battles an opponent's monster, that monster's effects are negated during t", "Each time it destroys an opponent's monster by battle, inflict damage to your op" }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
