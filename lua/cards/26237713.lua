-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26237713, "Pendulum Treasure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Pendulum Monster from your Deck to your Extra Deck face-up.",
    operation = function(g)
      kit.op(g, { op = "addExtraDeck", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
