-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51227866, "Sky Striker Mecha - Shark Cannon", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "If you control no monsters in your Main Monster Zone: Target 1 monster in your opponent's GY; banish that monster, or, if you have 3 or more Spells in your GY, you can Special Summon that monster to your field instead, but it cannot attack.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
