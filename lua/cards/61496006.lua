-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61496006, "Abyss Shark", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If all monsters you control are WATER (min. 1): You can Special Summon this card from your hand, and if you do, add 1 Level 3, 4, or 5 Fish monster from your Deck to your hand, except \"Abyss Shark\".",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fish", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
