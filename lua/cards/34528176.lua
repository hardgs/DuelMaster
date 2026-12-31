-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34528176, "Dragunity Knight - Areus", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target face-up cards your opponent controls, up to the number of face-up Monster Cards in your Spell & Trap Zone; negate their effects until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave", "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is equipped to a monster: You can Special Summon this card, then you can Special Summon 1 \"Dragunity\" Tuner from your GY.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "dragunity" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
