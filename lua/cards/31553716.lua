-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31553716, "Spear Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent. If this card attacks, it is changed to Defense Position at the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
