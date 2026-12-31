-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25158975, "Destiny HERO - Destro-Dogma", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect (Quick Effect): You can Fusion Summon 1 Warrior or DARK Fusion Monster from your Extra Deck, by shuffling its materials from your hand, field, and/or GY into the Deck.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Warrior", attribute = "DARK", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
