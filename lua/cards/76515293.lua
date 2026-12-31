-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76515293, "Xing Zhen Hu", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Xing Zhen Hu",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate by selecting 2 Set Spell or Trap Cards on the field. The selected Spell or Trap Cards cannot be activated.",
    props = { "negate_traps" },
  }
end)
