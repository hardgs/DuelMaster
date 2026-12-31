-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(613496, "Over Tuning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Tuner: Special Summon 1 Tuner from your hand, Deck, or GY, also you cannot Special Summon from the Extra Deck for the rest of this turn after this card resolves, except Synchro Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
