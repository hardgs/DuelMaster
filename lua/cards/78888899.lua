-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78888899, "Centur-Ion Emeth VI", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn, if this card is in your hand or GY (Quick Effect): You can target 1 \"Centur-Ion\" monster you control, except \"Centur-Ion Emeth VI\"; place it in your Spell & Trap Zone as a face-up Continuous Trap, and if you do, Special Summon this card, also you cannot Special Summon \"C",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "centur-ion", "centur-ion emeth vi" }, kind = "monster" } })
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if this card is a Continuous Trap: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
