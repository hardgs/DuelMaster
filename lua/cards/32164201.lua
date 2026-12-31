-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32164201, "ZW - Pegasus Twin Saber", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent's LP are at least 2000 higher than yours, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 \"Utopia\" monster you control; equip this card you control to it as an Equip Spell that gives it 1000 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
