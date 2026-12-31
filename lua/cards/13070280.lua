-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13070280, "Play of the Tistina", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Tistina\" monster from your hand or GY in Defense Position, but return it to the hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "tistina" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
