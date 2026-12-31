-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88346805, "You're Finished", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If 10 or more cards and/or effects have been activated during this turn: Special Summon this card as an Effect Monster (Cyberse/DARK/Level 10/ATK 3000/DEF 3000) (this card is also still a Trap), but Set it in your Spell & Trap Zone during your End Phase.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect, while this card is in your Monster Zone (Quick Effect): You can destroy as many cards your opponent controls as possible, then Set this card in your Spell & Trap Zone.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
