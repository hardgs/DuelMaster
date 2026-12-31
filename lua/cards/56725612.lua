-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56725612, "Fairy Tail Ball", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent Special Summons a monster(s) and you control a \"Fairy Tail\" monster (except during the Damage Step): You can target 1 Effect Monster your opponent controls; negate its effects, also its name becomes \"Prince of Fairies\".",
    condition = function(g) return (g.event.player ~= g.player) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "fairy tail" }, race = "Fairy", kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
