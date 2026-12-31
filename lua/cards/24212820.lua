-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24212820, "The Phantom Knights of Dark Gauntlets", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 \"Phantom Knights\" Spell/Trap from your Deck to the GY. When an opponent's monster declares a direct attack while you control no cards and this card is in your GY: Special Summon this card in Defense Position as an Effect Monster (Warrior/DARK/Level 4/ATK 300/DEF 600), but banish it when it le",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 300 })
    end,
  }
end)
