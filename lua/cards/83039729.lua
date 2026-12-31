-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83039729, "Grandmaster of the Six Samurai", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Six Samurai\" monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card in your possession is destroyed by an opponent's card effect: Target 1 \"Six Samurai\" monster in your GY; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
