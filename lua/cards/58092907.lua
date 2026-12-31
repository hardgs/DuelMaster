-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58092907, "Performapal Celestial Magician", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When exactly 1 face-up Fusion, Synchro, or Xyz Monster you control that was Special Summoned from the Extra Deck is destroyed by battle, or an opponent's card effect: You can Special Summon that destroyed monster, then destroy this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card was Normal or Special Summoned this turn: You can apply the following effect(s) for the rest of this turn, based on the other monsters you currently control.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion: This card can attack directly.", "Synchro: Your opponent cannot activate monster effects.", "Xyz: This card's ATK becomes double its original ATK.", "Pendulum: During the End Phase, add 1 Pendulum Monster from your Deck to your ha" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "lock", who = "opponent", kind = "monster", dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
      end
      if opt == 4 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
