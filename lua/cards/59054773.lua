-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59054773, "Ignister A.I.Land", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters in your Main Monster Zone: You can Special Summon 1 Level 4 or lower \"@Ignister\" monster from your hand, but for the rest of this turn, you cannot Special Summon monsters with the same original Attribute by the effect of \"Ignister A.I.Land\", also you cannot Special Summon ",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "@ignister" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY: You can banish 1 \"@Ignister\" monster from your GY; Set this card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "@ignister" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
