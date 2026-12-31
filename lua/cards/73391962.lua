-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73391962, "Azamina Mu Rcielago", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 500 ATK/DEF for each \"Azamina\" monster you control.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "azamina" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned: You can add 1 \"Azamina\" or \"Sinful Spoils\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "azamina", "sinful spoils" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can add 1 \"Sinful Spoils\" Spell from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sinful spoils" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
