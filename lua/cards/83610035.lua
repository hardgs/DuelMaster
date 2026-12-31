-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83610035, "Therion \"Lily\" Borea", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each of the following effects of \"Therion \"Lily\" Borea\" once per turn.\n\u{25cf} You can target 1 \"Therion\" monster or 1 Plant monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n\u{25cf} You can send 1 card from your hand or field to the GY",
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "therion" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
