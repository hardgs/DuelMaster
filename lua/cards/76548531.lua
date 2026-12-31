-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76548531, "Gorgonic Umbral Horror", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no monsters, or all monsters you control are \"Umbral Horror\" monsters: You can Special Summon this card from your hand, and if you do, add 1 non-Rock \"Umbral Horror\" monster from your Deck to your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "umbral horror" }, race = "Rock", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
