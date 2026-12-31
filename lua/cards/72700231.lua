-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72700231, "Yuki-Musume, the Ice Mayakashi", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Mayakashi\" card, other than \"Yuki-Musume, the Ice Mayakashi\" while this card is in your hand or GY: You can Special Summon this card, then send 1 Zombie monster from your Deck to the GY.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "mayakashi" }, kind = "monster" } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
