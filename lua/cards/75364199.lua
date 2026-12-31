-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75364199, "Mutually Affured Destruction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Both players must keep their hands revealed this turn. While their hands are revealed by this effect, if they both have a card with the same name in their hands, neither player can activate cards with that name, or their effects.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
