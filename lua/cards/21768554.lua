-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21768554, "Mass Hypnosis", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while you control an \"Alien\" monster. Select and take control of up to 3 of your opponent's monsters that each have an A-Counter(s) on them. This card is destroyed during the End Phase of the turn it is activated.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
