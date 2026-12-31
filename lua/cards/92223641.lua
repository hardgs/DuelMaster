-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92223641, "The Fountain in the Sky", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a LIGHT monster is destroyed by battle and sent to your Graveyard, you can remove that monster from play to gain Life Points equal to its ATK.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
