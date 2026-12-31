-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71607202, "Muckraker From the Underworld", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Fiend monster in your GY, except \"Muckraker From the Underworld\"; discard 1 card, and if you do, Special Summon that monster, also you cannot Special Summon monsters for the rest of this turn, except Fiend monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "muckraker from the underworld" }, race = "Fiend", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
