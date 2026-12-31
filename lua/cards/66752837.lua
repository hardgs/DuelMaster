-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66752837, "Keeper of the Shrine", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is in your hand or GY, if a face-up Dragon monster on the field, except \"Keeper of the Shrine\", is sent to the GY by a card effect or because it was destroyed by battle: You can Special Summon this card, then, if that monster sent to the GY is a Normal Monster, you can add 1 Dragon N",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { race = "Dragon", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
