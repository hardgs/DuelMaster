-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28645123, "A.I. Challenge You", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Monsters your opponent controls lose 100 ATK for each card you control. If your \"@Ignister\" monster battles, your opponent cannot activate cards or effects until the end of the Damage Step. When your \"@Ignister\" monster is destroyed by battle: You can target 1 other Cyberse monster with 2300 ATK in ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Cyberse", kind = "monster", atk = 2300, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
