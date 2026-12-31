-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10604644, "Therion \"King\" Regulus", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each of the following effects of \"Therion \"King\" Regulus\" once per turn.\n\u{25cf} You can target 1 \"Therion\" monster or 1 Machine monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n\u{25cf} When your opponent activates a card or effect (Qu",
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "therion" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
