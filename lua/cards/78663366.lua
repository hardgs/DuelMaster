-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78663366, "Evilswarm Thunderbird", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a card or effect is activated (except during the Damage Step): You can banish this card you control.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "During the next Standby Phase, return this card banished by this effect to the field, and if you do, it gains 300 ATK.",
    stat = { atk = 300 },
  }
end)
