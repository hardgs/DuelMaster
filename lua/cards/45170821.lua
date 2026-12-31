-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45170821, "Vision HERO Adoration", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up monster your opponent controls and 1 other \"HERO\" monster you control; the opponent's targeted monster loses ATK and DEF equal to the ATK of your targeted monster, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "hero" }, kind = "monster", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
