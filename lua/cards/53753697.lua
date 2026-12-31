-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53753697, "Zoa the Fiendish Beast", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If this card is in your hand: You can Special Summon this card in Defense Position, then if \"Max Metalmorph\" is not in your GY, your opponent can Special Summon 1 monster from their hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can Set 1 \"Metalmorph\" Trap from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "metalmorph" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
