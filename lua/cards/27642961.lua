-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27642961, "SPYRAL MISSION - Assault", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy this card during your 3rd End Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a \"SPYRAL\" monster you control destroys a monster by battle, or if you destroy a card(s) on the field with a \"SPYRAL\" monster's effect you control: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your Graveyard; Special Summon 1 \"SPYRAL\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "spyral" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
