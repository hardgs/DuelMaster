-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93581434, "Gouki Ringtrainer", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters: You can reveal this card in your hand, then target 1 \"Gouki\" Link Monster in your GY; Special Summon this card from your hand, then, Special Summon the target, but it loses 500 ATK.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gouki" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a \"Gouki\" Link Monster, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
