-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87255382, "Heraldic Beast Amphisbaena", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard 1 other \"Heraldic Beast\" monster; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Heraldic Beast\" monster; this card gains 800 ATK until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
