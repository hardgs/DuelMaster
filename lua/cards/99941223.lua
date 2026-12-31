-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99941223, "Darklord Dance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fusion Summon 1 DARK Fairy Fusion Monster from your Extra Deck, by banishing monsters from your hand, field, and/or GY as material. The monster Special Summoned by this effect gains 1000 ATK. If Summoning a \"Darklord\" Fusion Monster this way, you can also use \"Darklord\" monsters your opponent contro",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Fairy", attribute = "DARK", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "grave", "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
