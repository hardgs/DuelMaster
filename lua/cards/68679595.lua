-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68679595, "Ultimate Leo Utopia Ray", function(c)
  c:ignition{
    range = { "monster" },
    description = "(This card is always treated as \"Number C39: Utopia Ray\".)\nOnce per turn: You can detach 1 material from this card; equip 1 \"ZW -\" monster from your Deck or Extra Deck to this card as if it were equipped by that monster's effect.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, while this card is equipped with a \"ZW -\" Monster Card (Quick Effect): You can target 1 Effect Monster your opponent controls; negate its effects, and if you do, halve its ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
