-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90506641, "Soul Unseal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If your opponent controls a monster and you control a Normal Monster: Choose 5 Normal Monsters in your Deck, add 1 of them to your hand and banish the rest.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
