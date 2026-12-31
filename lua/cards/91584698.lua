-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91584698, "Performapal Trump Witch", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters you control as Fusion Materials.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; add 1 \"Polymerization\" from your Deck or Graveyard to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
