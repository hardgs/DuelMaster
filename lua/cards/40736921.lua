-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40736921, "Xing Zhen Hu Replica", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Set Spell/Trap Card on the field. It cannot be activated. Cards and effects cannot be activated in response to this card's activation.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
