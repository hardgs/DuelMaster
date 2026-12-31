-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98154550, "Primitive Butterfly", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can increase the Levels of all Insect-Type monsters you currently control by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
