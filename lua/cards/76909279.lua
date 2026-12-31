-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76909279, "Enraged Battle Ox", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a Beast, Beast-Warrior, or Winged Beast-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
