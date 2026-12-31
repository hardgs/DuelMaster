-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12197223, "Shiina, Twin Tempests of Celestial Thunder", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect, while you control a WIND monster (Quick Effect): You can Special Summon this card from your hand, then apply the following effect based on what was activated.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Return all face-up monsters on the field to the hand, except \"Shiina, T", "Spell/Trap: Return all Spells/Traps on the field to the hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
