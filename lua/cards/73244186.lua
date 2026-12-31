-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73244186, "Moray of Avarice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 face-up Fish, Sea Serpent, or Aqua monster you control; draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
