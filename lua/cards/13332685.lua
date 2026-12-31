-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13332685, "Ame no Habakiri no Mitsurugi", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 800 ATK.",
    stat = { atk = -800 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; Special Summon 1 \"Mitsurugi\" monster from your Deck, then Tribute 1 monster you control.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mitsurugi" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can add 1 \"Mitsurugi\" card from your Deck to your hand, except \"Ame no Habakiri no Mitsurugi\", then you can Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mitsurugi" } }, n = { min = 1, max = 1 } }, reveal = true })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
