-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38148100, "Aromaseraphy Rosemary", function(c)
  c:continuous{
    range = { "monster" },
    description = "While your LP is higher than your opponent's, all Plant-Type monsters you control gain 500 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you gain LP: Target 1 face-up card your opponent controls; that face-up card has its effects negated until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
