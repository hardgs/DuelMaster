-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93020401, "Mekk-Knight Orange Sunset", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If 2 or more cards are in the same column, you can Special Summon this card (from your hand) in that column.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an opponent's card in this card's column is destroyed by battle, or leaves the field: You can Special Summon 1 \"Mekk-Knight\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "mekk-knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
