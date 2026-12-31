-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48829461, "Malefic Paradox Gear", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Field Spell is on the field: You can Tribute this card; Special Summon 1 \"Malefic Parallel Gear\" from your Deck, then, add 1 \"Malefic\" monster from your Deck to your hand, except \"Malefic Paradox Gear\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "malefic parallel gear" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "malefic" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Malefic\" monster would banish a monster to Special Summon itself by its own way, you can banish this card you control or in your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
