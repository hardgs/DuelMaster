-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11375683, "Tindangle Trinity", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can Special Summon 1 \"Tindangle Base Gardna\" from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tindangle base gardna" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card was flipped face-up, your \"Tindangle\" monsters cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "tindangle" }, kind = "monster", faceUp = true }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Link Material for the Link Summon of a \"Tindangle\" monster: You can add 1 \"Gergonne's End\" from your Deck to your hand, and if you do, send 1 Spell/Trap from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gergonne's end" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
