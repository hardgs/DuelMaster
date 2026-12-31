-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67559101, "Chronomaly Mud Golem", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a \"Chronomaly\" monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
