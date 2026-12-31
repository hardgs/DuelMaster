-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1683982, "Viper's Grudge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Non-Reptile monsters you control cannot attack, also you cannot activate their effects. If a face-up Reptile monster(s) you control is destroyed by battle or sent to the GY: You can Special Summon 1 Level 4 or lower Reptile monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    description = "If this card is destroyed in the Spell & Trap Zone: You can return all your banished Reptile monsters to your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
