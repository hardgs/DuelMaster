-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56675280, "Performapal Parrotrio", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control a \"Performapal\", \"Magician\", or \"Odd-Eyes\" card in your other Pendulum Zone, except \"Performapal Parrotrio\": You can make this card's Pendulum Scale become 7 until the end of this turn.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "performapal" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle: You can Special Summon 1 \"Performapal\" monster from your Deck, except a Pendulum Monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
