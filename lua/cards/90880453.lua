-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90880453, "Elfnotes: A Plea for Help", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent cannot target the monster in your center Main Monster Zone with card effects. This card gains the appropriate effects, based on the Attribute(s) of the monster in your center Main Monster Zone.\n\u{25cf} FIRE or EARTH: If your Synchro Monster attacks a Defense Position monster, inflict piercin",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
