-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36346532, "Paleozoic Cambroraster", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other monsters' effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 Set card in the Spell & Trap Zone; send it to the GY, and if you do, Set 1 \"Paleozoic\" Trap directly from your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "paleozoic" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If a Set card(s) you control would be destroyed by card effect, you can banish this card from your field or GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
