-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93469007, "Assault Overload", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 \"/Assault Mode\" monster. Inflict damage to both players equal to its Level x 200.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "/assault mode" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
