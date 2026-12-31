-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4055337, "Orcust Knightmare", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a Link Monster.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 face-up monster on the field; you cannot Special Summon monsters, except DARK monsters, for the rest of this turn, also send 1 DARK Machine monster from your Deck to the GY, except \"Orcust Knightmare\", and if you do, the targeted monster gains ATK",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Machine", attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
