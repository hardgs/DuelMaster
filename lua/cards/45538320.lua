-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45538320, "Spiritual Art Familiars", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Familiar-Possessed\" card.)\nIf this card is Normal or Special Summoned: You can add 1 \"Possessed\" Spell/Trap or 1 \"Grand Spiritual Art - Ichirin\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "possessed", "grand spiritual art - ichirin" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can Special Summon 1 Spellcaster monster with 1500 DEF from your Deck or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { race = "Spellcaster", kind = "monster", def = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
