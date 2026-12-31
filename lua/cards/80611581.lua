-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80611581, "Floowandereeze & Empen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "If this card is Tribute Summoned: You can add 1 \"Floowandereeze\" Spell/Trap from your Deck to your hand, then immediately after this effect resolves, you can Normal Summon 1 monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "floowandereeze" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "Once per battle, during damage calculation, if this card battles an opponent's monster (Quick Effect): You can banish 1 card from your hand; that opponent's monster's current ATK/DEF become halved until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "end_turn" })
    end,
  }
end)
