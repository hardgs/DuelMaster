-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17841097, "Needle Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is used as a Synchro Material Monster for a Synchro Monster, during battle between that Synchro Monster and a Defense Position monster whose DEF is lower than the ATK of that Synchro Monster, inflict the difference as Battle Damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
