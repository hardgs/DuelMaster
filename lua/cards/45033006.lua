-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45033006, "Ally of Justice Enemy Catcher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can take control of 1 face-down Defense Position monster your opponent controls, until the End Phase of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
