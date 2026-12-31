-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2606417, "Reversal Box", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase: Roll a six-sided die, and place counters on this card (max. 6), up to the result. When a monster effect is activated on your opponent's field, or once per battle, during damage calculation, if your opponent's monster attacks: You can remove 1 counter from this card, then ta",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dark time wizard" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
