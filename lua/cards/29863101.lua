-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29863101, "Assault Teleport", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 1 \"/Assault Mode\" monster from your hand to the Deck. Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "/assault mode" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
