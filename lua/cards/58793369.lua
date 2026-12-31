-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58793369, "Drytron Fafnir", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Drytron\" Spell/Trap from your Deck to your hand, except \"Drytron Fafnir\". The activation and the activated effects of Ritual Spell Cards cannot be negated.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "drytron" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster is Normal or Special Summoned face-up while you control a \"Drytron\" monster (except during the Damage Step): You can reduce that monster's Level by 1 per 1000 of its current ATK (min. Level 1) for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
