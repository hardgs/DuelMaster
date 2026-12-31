-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68625623, "Unchained Zealot - Kamra", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can target up to 3 cards you control; destroy them, Special Summon this card, then you can apply any of these effects in sequence (once each), based on the original types of those destroyed cards.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Draw 1 card.", "Spell: Change 1 monster's battle position.", "Trap: Destroy 1 other card on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field is destroyed by card effect: You can destroy all monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
