-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60461804, "Destiny HERO - Destroyer Phoenix Enforcer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 200 ATK for each \"HERO\" card in your GY.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "hero" }, kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can destroy both 1 card you control and 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can activate this effect; Special Summon 1 \"Destiny HERO\" monster from your GY during the Standby Phase of the next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
