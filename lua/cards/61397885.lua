-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61397885, "Phantasm Spiral Power", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If all monsters you control are Normal Monsters (min. 1): Target 1 Effect Monster your opponent controls; until the end of this turn, it loses 1000 ATK and DEF, also it has its effects negated. If \"Umi\" is on the field, you can activate this card from your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard, then target 1 Normal Monster you control; equip 1 \"Phantasm Spiral\" Equip Spell Card from your hand or Graveyard to that Normal Monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
