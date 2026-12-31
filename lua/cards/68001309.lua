-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68001309, "Subterror Cave Clash", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Subterror\" monsters you control gain 500 ATK and DEF for each Set monster on the field.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "subterror" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a \"Subterror\" monster you control inflicts battle damage to your opponent: You can target 1 \"Subterror\" card in your Graveyard, except \"Subterror Cave Clash\"; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "subterror", "subterror cave clash" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
