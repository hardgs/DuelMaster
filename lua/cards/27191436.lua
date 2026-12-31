-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27191436, "Burst Return", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a face-up \"Elemental HERO Burstinatrix\": Return all face-up \"Elemental HERO\" monsters on the field to the hand, except \"Elemental HERO Burstinatrix\".",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "elemental hero" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
