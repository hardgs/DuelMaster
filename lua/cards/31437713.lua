-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31437713, "Number 82: Heartlandraco", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a face-up Spell, your opponent cannot target this card for attacks.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; this turn, this card can attack your opponent directly, but other monsters cannot attack.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
