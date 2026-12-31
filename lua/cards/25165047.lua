-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25165047, "Life Stream Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can make your LP become 4000.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this face-up card on the field would be destroyed, you can banish 1 Equip Spell Card from your Graveyard instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
