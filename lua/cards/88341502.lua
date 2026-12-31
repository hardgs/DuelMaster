-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88341502, "Ebon Arrow", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Ebon Arrow",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Select 1 face-up monster you control. Until the End Phase, it loses 500 ATK and during battle between that attacking monster and a Defense Position monster whose DEF is lower than the selected monster's ATK, inflict the difference as Battle Damage to your opponent.",
    stat = { atk = -500 },
  }
end)
