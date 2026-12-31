-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37803970, "Amazing Pendulum", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no cards in your Pendulum Zones: Add 2 face-up \"Magician\" Pendulum Monsters with different names from your Extra Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "magician" }, kind = "monster", faceUp = true }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
