-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7845138, "Endless Decay", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you have 2000 LP or less, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: This card's ATK becomes half the opponent's LP.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
