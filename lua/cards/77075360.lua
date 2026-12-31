-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77075360, "Junk Speeder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can Special Summon as many \"Synchron\" Tuners as possible with different Levels from your Deck, in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "synchron" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an attack is declared involving this card that was Synchro Summoned this turn and another monster: You can make this card's ATK become double its original ATK until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
end)
