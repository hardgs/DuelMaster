-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3259760, "Spellbound", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "All face-up monsters your opponent currently controls cannot be Tributed, or used as material for a Fusion, Synchro, Xyz, or Link Summon, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
