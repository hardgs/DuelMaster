-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82661461, "Performapal Odd-Eyes Valet", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can make that opponent's monster lose 300 ATK for each face-up Pendulum Monster in your Extra Deck.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send 1 \"Performapal\" or \"Odd-Eyes\" monster from your Deck to the GY, except \"Performapal Odd-Eyes Valet\", and if you do, this card's Level becomes the same as that monster's, until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "performapal", "odd-eyes" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
