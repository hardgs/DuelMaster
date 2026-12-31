-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8454126, "Conductor of Nephthys", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "ritual_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Ritual Summoned: You can Special Summon 1 \"Nephthys\" Ritual Monster from your hand or Deck, except \"Conductor of Nephthys\" (this is treated as a Ritual Summon).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "nephthys" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed or destroyed by a \"Nephthys\" card effect: You can activate this effect; during the next Standby Phase, destroy up to 3 \"Nephthys\" cards, except Ritual Monsters, 1 each from your hand, Deck, and field.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "nephthys" } }, n = { min = 1, max = 3 } } })
    end,
  }
end)
