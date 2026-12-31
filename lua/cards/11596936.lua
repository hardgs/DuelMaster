-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11596936, "Reckoned Power", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Destroy all face-down Spell and Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
