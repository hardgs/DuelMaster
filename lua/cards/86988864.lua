-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86988864, "3-Hump Lacooda", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there are 3 face-up \"3-Hump Lacooda\" cards on your side of the field, Tribute 2 of them to draw 3 cards.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "3-hump lacooda" }, faceUp = true } }, g) >= 3 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
