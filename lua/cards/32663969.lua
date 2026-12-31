-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32663969, "Domino Effect", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a monster your opponent controls is destroyed by battle and sent to the Graveyard, you can send 1 monster you control to the Graveyard to destroy 1 monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
