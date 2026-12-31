-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99927991, "Adamancipator Friends", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Excavate the top cards of your Deck equal to the number of Rock monsters you control +5, and if you do, you can add to your hand 1 excavated Rock monster with a Level equal to or lower than the number of the excavated cards, also place the remaining cards on the bottom of your Deck in any order. For",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
