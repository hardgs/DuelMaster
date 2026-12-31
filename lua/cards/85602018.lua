-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85602018, "Last Will", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a monster on your side of the field was sent to your Graveyard this turn, you can Special Summon 1 monster with an ATK of 1500 points or less from your Deck once during this turn. Then shuffle your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
