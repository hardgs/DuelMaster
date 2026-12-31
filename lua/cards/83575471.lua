-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83575471, "Advanced Crystal Beast Ruby Carbuncle", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is treated as a Continuous Spell: You can Special Summon this card, then you can Special Summon as many \"Advanced Crystal Beast\" Monster Cards as possible from your Spell & Trap Zones.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "advanced crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
