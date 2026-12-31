-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32999573, "Xyz Override", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If an Xyz Monster on the field would activate its effect by detaching its own Xyz Material(s), its controller can banish 1 card from their hand face-down instead of detaching 1 of those Xyz Materials. Each player can only use this effect once per turn.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "hand", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
