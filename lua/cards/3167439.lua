-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3167439, "Dark World Punishment", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster(s) would be Normal or Special Summoned: You can negate the Summon, and if you do, destroy that monster(s), then discard 1 Fiend monster. If a \"Dark World\" monster(s) you control would be destroyed by battle or an opponent's card effect, you can banish this card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
