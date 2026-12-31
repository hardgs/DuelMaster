-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50311058, "Goblin Biker Grand Stampede", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During the Main Phase, you can: Immediately after this effect resolves, Xyz Summon 1 Xyz Monster, using only \"Goblin\" monsters you control. If you control a \"Goblin\" Xyz Monster: You can target 1 Effect Monster on the field; detach 1 Xyz Material from a monster on either field, and if you do, negate",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "goblin" }, kind = "monster", isXyz = true } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
