-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32036866, "F.A. Overheat", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If only your opponent controls a monster: Special Summon 1 \"F.A.\" monster from your hand, and if you do, increase its Level by 3 until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 3, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in the GY and you control no cards in your Field Zone: You can banish this card from the GY; activate 1 \"F.A.\" Field Spell directly from your hand or GY. Overheat\" once per turn.",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
