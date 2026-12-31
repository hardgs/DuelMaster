-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18294799, "Schwarzschild Infinity Dragon", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or your opponent controls a monster with 2000 or more ATK: You can Special Summon this card from your hand, and if you do, Special Summon 1 Level 8 LIGHT or DARK Dragon monster from your Deck in Defense Position, except \"Schwarzschild Infinity Dragon\", but negate its effe",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
