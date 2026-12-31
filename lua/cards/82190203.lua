-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82190203, "Wings of Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: Add 1 \"Supreme King Dragon\" or \"Supreme King Gate\" Pendulum Monster from your Deck to your hand, or if you control \"Supreme King Z-ARC\", you can Special Summon it instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "supreme king dragon", "supreme king gate" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
