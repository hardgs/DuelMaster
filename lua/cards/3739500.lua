-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3739500, "Ruler of the End of the World", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand, pay 2000 LP, then banish 1 Ritual Spell from your Deck; apply that card's activation effect that Ritual Summons a monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can pay 2000 LP; destroy all other cards on the field, then this card gains 2900 ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 2900, dur = "end_turn" })
    end,
  }
end)
