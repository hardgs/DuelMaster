-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18895832, "System Down", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 LP; banish all Machine-Type monsters your opponent controls and in their Graveyard.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
