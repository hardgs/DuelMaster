-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81650695, "Power Patron DoomZ", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 other Effect Monster you control; Special Summon from your Extra Deck, 1 \"DoomZ\" Xyz Monster or \"Jupiter the Power Patron of Destruction\", with the same Rank as the Level of that monster you control, by using that monster as material (this is treated as an Xyz Summon), and if you do",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isEffect = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can add 1 \"DoomZ\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "doomz" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
