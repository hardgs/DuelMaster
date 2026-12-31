-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25853045, "Full Armored Black Ray Lancer", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can also Xyz Summon this card by using a Rank 3 WATER Xyz Monster you control that has no Xyz Materials as the Xyz Material.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { attribute = "WATER", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each Xyz Material attached to it.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { isXyz = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: You can target 1 Spell/Trap Card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
