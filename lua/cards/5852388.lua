-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5852388, "Xeno Meteorus", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is destroyed by battle or card effect: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can destroy 1 Dinosaur monster in your hand or field, then Special Summon 1 Dinosaur Normal Monster from your hand or Deck, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Dragon, Dinosaur, Sea Serpent, or Wyrm monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Dinosaur", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
