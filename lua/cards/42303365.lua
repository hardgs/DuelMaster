-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42303365, "Reptilianne Viper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can select and take control of 1 face-up monster with 0 ATK your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", atk = 0, faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
