-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26185991, "Pinch Hopper", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card you control is sent to your GY: You can Special Summon 1 Insect monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
