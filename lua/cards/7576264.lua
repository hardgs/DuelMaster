-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7576264, "Phantom Beast Wild-Horn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
