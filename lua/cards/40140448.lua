-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40140448, "Ancient Warriors - Masterful Sun Mou", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you control another \"Ancient Warriors\" monster, your opponent's monsters cannot target this card for attacks. You can only use each of the following effects of \"Ancient Warriors - Masterful Sun Mou\" once per turn.\n\u{25cf} You can send 1 card from your hand or field to the GY; add 1 \"Ancient Warriors",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient warriors" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
