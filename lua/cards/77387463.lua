-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77387463, "Vulcan Dragni the Cubic King", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned from the hand: Inflict 800 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "At the end of the Damage Step, if this card battled: You can target up to 3 \"Vijam the Cubic Seed\" in your Graveyard; send this card to the Graveyard, and if you do, Special Summon them, then you can add 1 \"Indiora Doom Volt the Cubic Emperor\" from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "vijam the cubic seed" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "indiora doom volt the cubic emperor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
