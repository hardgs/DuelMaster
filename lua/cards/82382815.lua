-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82382815, "Champion's Vigilance", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "If you control a Level 7 or higher Normal Monster, when a monster would be Summoned OR a Spell/Trap Card is activated: Negate the Summon or activation, and if you do, destroy that card.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "monster", levelMin = 7, isNormal = true } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
