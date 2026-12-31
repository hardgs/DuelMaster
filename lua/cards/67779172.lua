-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67779172, "Black-Winged Strafe", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 \"Blackwing\" monster from your hand to the Graveyard to select 1 Defense Position monster your opponent controls. Send that monster to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "blackwing" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
