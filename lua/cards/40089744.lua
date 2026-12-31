-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40089744, "Gateway to Chaos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Add 1 \"Black Luster Soldier\" Ritual Monster or 1 \"Gaia The Fierce Knight\" monster from your Deck to your hand. Each time a Monster Card(s) is sent from the hand or field to the GY, place 1 Spell Counter on this card for each of those cards (max. 6).",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "black luster soldier", "gaia the fierce knight" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can remove 3 Spell Counters from this card; add 1 Ritual Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
