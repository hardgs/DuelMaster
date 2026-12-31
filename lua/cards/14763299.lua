-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14763299, "Solo the Melodious Songstress", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster and you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 \"Melodious\" monster from your Deck, except \"Solo the Melodious Songstress\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "melodious" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
