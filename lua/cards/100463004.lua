-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100463004, "Cubic Vajra", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 card from your Deck to your hand that has an effect that places Cubic Counter(s), then if you added a monster, inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 \"Vijam the Cubic Seed\" from your GY, then you can Fusion Summon 1 \"Cubic\" Fusion Monster from your Extra Deck, using monsters from your hand or field.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "vijam the cubic seed" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "cubic" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
