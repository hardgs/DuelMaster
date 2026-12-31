-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38107923, "Dark Nephthys", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you have 3 or more DARK monsters in your Graveyard and this card in your hand: You can banish 2 of them from your Graveyard; send this card from your hand to the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During your next Standby Phase after this card was sent to the Graveyard by this effect: Special Summon this card from the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned: Target 1 Spell/Trap Card on the field; destroy that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
