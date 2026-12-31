-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43215738, "Mementotlan Fracture Dance", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Memento\" monster: Target 1 card on the field; destroy it, then, if you control \"Mementoal Tecuhtlica - Combined Creation\", you can destroy 1 more card on the field. When an attack is declared involving your \"Memento\" monster and an opponent's monster: You can banish this card from ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
    end,
  }
end)
