-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83982270, "Cloudian - Poison Cloud", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, if it was face-up at the start of the Damage Step: Destroy the monster that destroyed it, and if you do, inflict 800 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
