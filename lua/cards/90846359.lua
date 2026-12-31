-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90846359, "Rivalry of Warlords", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player can only control 1 Type of monster. Send all other face-up monsters they control to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
