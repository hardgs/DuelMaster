-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84749824, "Solemn Warning", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster(s) would be Summoned, OR when a Spell/Trap Card, or monster effect, is activated that includes an effect that Special Summons a monster(s): Pay 2000 LP; negate the Summon or activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
