-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89477759, "Number C1000: Numerounius", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can detach 1 material from this card; destroy 1 other monster on the field.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase: Destroy as many other monsters on the field as possible (min. 1), then you can Special Summon 1 monster from your opponent's GY to your field in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card you control is destroyed by an opponent's card effect while it has material, and is sent to your GY: You can Special Summon 1 \"Number iC1000: Numerounius Numerounia\" from your Extra Deck, and if you do, attach this card to it as material.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "number ic1000: numerounius numerounia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
