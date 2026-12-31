-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47482043, "Ancient Gear Reborn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control no monsters: You can target 1 \"Ancient Gear\" monster in your Graveyard; Special Summon it, and if you do, it gains 200 ATK (even if this card leaves the field). You can only control 1 \"Ancient Gear Reborn\".",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ancient gear" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
