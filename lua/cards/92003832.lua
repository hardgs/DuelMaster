-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92003832, "Gold Pride - Roller Baller", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your LP are lower than your opponent's: You can Special Summon this card from your hand.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Fusion Summon 1 \"Gold Pride\" Fusion Monster from your Extra Deck, using monsters from your hand or field as material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "gold pride" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
