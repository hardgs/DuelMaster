-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38203732, "Pendulum Paradox", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 2 face-up Pendulum Monsters with the same Pendulum Scale, but different names, from your Extra Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", faceUp = true }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
