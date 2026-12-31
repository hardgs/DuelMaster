-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15941690, "Chronomaly Crystal Bones", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a monster and you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When you do: You can Special Summon 1 \"Chronomaly\" monster from your hand or Graveyard, except \"Chronomaly Crystal Bones\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "chronomaly" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
