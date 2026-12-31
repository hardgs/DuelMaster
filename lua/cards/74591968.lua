-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74591968, "Mystic Swordsman LV4", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card attacked a face-down Defense Position monster: Destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "During the End Phase, if this card destroyed a monster by battle this turn: You can send this face-up card to the Graveyard; Special Summon 1 \"Mystic Swordsman LV6\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "mystic swordsman lv6" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
