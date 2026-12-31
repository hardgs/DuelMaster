-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33814281, "Dark Contract with Patent License", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a monster(s) with the same card type (Fusion, Synchro, Xyz, or Link) as a \"D/D/D\" monster you control (except during the Damage Step): You can inflict 1000 damage to your opponent, also, while this card is on the field, your opponent cannot Special Summon monsters wi",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can add 1 \"D/D\" monster from your GY, or 1 face-up \"D/D\" Pendulum Monster from your Extra Deck, to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
