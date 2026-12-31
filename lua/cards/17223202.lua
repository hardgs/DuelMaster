-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17223202, "Amazoness Chain Master - Brink of Death Chain Dance", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY and you have another \"Amazoness\" monster in your GY: You can pay 1000 LP; your opponent can choose 1 Level 10 monster in their Deck or Extra Deck, and if they do, you can Special Summon it to your field, ignoring its Summoning conditions, but neither player can activat",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
