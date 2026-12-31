-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73787254, "Saber Vault", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each face-up \"X-Saber\" monster on the field gains 100 ATK x its Level, and loses 100 DEF x its Level.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "x-saber" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = -100 })
    end,
  }
end)
