-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30464153, "Uminotaurus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a Fish, Sea Serpent, or Aqua-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
