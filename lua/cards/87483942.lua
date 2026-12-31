-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87483942, "Senior Silver Ninja", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is flipped face-up: You can Special Summon any number of \"Ninja\" monsters, except \"Senior Silver Ninja\", from your hand and/or Graveyard in face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "ninja", "senior silver ninja" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
