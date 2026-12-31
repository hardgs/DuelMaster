-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94203886, "Gagaga Child", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Gagaga\" monster other than \"Gagaga Child\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you do: You can target 1 \"Gagaga\" monster you control with a different Level than this card; this card's Level becomes the Level of that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gagaga" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
