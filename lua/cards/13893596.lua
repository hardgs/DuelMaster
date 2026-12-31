-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13893596, "Exodius the Ultimate Forbidden Lord", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: Send 1 monster from your hand or Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each Normal Monster in your Graveyard.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { kind = "monster", isNormal = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "If this face-up card would leave the field, banish it instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
