-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62681049, "Dizzying Winds of Yosen Village", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card only if you control a Level 6 or higher \"Yosenju\" monster. While you have a \"Yosenju\" card in your Pendulum Zone, if a monster would be returned from the field to the hand by a card effect, shuffle it into the Deck instead, unless it is a \"Yosenju\" monster.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
