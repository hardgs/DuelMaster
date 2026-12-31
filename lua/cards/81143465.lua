-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81143465, "Tragic Twin Twined Jewels", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a monster you control that was Special Summoned from the Extra Deck. If your opponent Special Summons a monster(s) from the Extra Deck with ATK higher than the equipped monster (except during the Damage Step): You can target 1 of them; destroy the targeted monster, destroy the equipped",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
