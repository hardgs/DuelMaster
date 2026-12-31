-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24175232, "Cerulean Sacred Phoenix of Nephthys", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with \"Rebirth of Nephthys\". You can only use each of the following effects of \"Cerulean Sacred Phoenix of Nephthys\" once per turn.\n\u{25cf} During your Main Phase: You can destroy \"Nephthys\" cards in your hand and/or face-up field, then destroy an equal number of monsters yo",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "nephthys" }, faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
