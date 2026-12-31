-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37953640, "Royal Swamp Eel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is used as a Synchro Material Monster, all the other Synchro Material Monsters must be Fish-Type.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
