-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31897444, "Defender of the Labyrinth", function(c)
  c:continuous{
    range = { "monster" },
    description = "Non-Effect Monsters you control gain 500 ATK, also all Effect Monsters your opponent controls lose 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's possession is destroyed by your opponent's card: You can target 1 non-Effect Monster in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
