-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11443677, "Blue-Eyes Tyrant Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by Trap Cards or effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the end of the Damage Step, if this card battled: You can target 1 Trap in your GY; Set it to your Spell & Trap Zone.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
