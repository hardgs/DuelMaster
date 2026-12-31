-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47736165, "Crystron Eleskeletus", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 500 ATK/DEF.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can add 1 \"Crystron\" card from your GY or banishment to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this Synchro Summoned card is destroyed by battle or card effect: You can Special Summon 1 \"Crystron\" monster from your GY or banishment.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "crystron" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
