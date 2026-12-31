-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92512625, "Solemn Scolding", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "If this is the only Set card in your Spell & Trap Zone, when a monster(s) would be Summoned, OR a Spell/Trap Card, or monster effect is activated: Pay 3000 LP; negate the Summon or activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
