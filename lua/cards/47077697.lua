-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47077697, "Urubonus, the Avatar of Malice", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 300 ATK/DEF.",
    stat = { atk = -300, def = -300 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 1 Reptile monster; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Reptile", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 monster; all monsters your opponent currently controls lose ATK/DEF equal to the original ATK of the Tributed monster, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
