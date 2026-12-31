-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91691605, "Destiny HERO - Drilldark", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 \"Destiny HERO\" monster from your hand with ATK less than or equal to this card's ATK on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
