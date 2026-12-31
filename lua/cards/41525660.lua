-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41525660, "Nazuki the Vaylantz Ninja", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If \"Vaylantz World - Shinra Bansho\" is in a Field Zone or if you control a WATER \"Vaylantz\" monster: You can Special Summon this card to your Main Monster Zone in its same column.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 other monster in either Main Monster Zone; move that monster to an adjacent (horizontal) Monster Zone.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Monster Zone moves to another Monster Zone: You can target 1 \"Vaylantz\" Monster Card in your Spell & Trap Zone; Special Summon it to your Main Monster Zone in its same column.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "vaylantz" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
