-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78447174, "Appliancer Socketroll", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Appliancer\" monster: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another \"Appliancer Socketroll\" is Special Summoned to your field while you control this monster (except during the Damage Step): You can Special Summon 1 \"Appliancer Socketroll\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "appliancer socketroll" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
