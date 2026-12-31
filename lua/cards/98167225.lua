-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98167225, "Vaalmonica Creation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While you have 6 or more Resonance Counters on your field, \"Vaalmonica\" Link Monsters you control gain 1200 ATK. If your opponent Special Summons a monster(s), you can (except during the Damage Step): Immediately after this effect resolves, Link Summon 1 \"Vaalmonica\" Link Monster.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "vaalmonica" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, atk = 1200, dur = "end_turn" })
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "vaalmonica" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card is sent from the hand or field to the GY: You can place Resonance Counters on 1 card in your Pendulum Zone that you can place a Resonance Counter on, so it has 3 Resonance Counters.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Resonance", n = 1, sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
