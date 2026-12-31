-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20989253, "Amazement Family Faces", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster your opponent controls equipped with your \"Attraction\" Trap(s); equip this card to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { names = { "attraction" }, kind = "trap" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is equipped to a monster, take control of the equipped monster. While you control the equipped monster, it gains 500 ATK, you cannot activate its effects, also it is treated as an \"Amazement\" monster.",
    stat = { atk = 500 },
  }
end)
