-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44308317, "Speaker for the Ice Barriers", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control an \"Ice Barrier\" monster: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If you control an \"Ice Barrier\" monster: You can banish this card from your GY; Special Summon 1 \"Ice Barrier Token\" (Aqua/WATER/Level 1/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Ice Barrier", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
