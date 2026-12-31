-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52860176, "Possessed Dark Soul", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this face-up card; take control of all face-up Level 3 or lower monsters your opponent currently controls.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
