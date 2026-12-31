-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98416533, "Melffy Wally", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Normal or Special Summons a monster(s) (except during the Damage Step), or if an opponent's monster targets this card for an attack: You can return this card to the hand, then you can Special Summon 2 \"Melffy\" monsters from your Deck with different names from each other, except \"Mel",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "melffy", "melffy wally" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can Special Summon this card from your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
