-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8057630, "Core Reinforcement", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select and Special Summon 1 \"Koa'ki Meiru\" monster from your Graveyard in Attack Position. When that monster is destroyed during your End Phase, the controller of this card takes damage equal to that monster's ATK.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "koa'ki meiru" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this card is removed from the field, destroy that monster. When that monster is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
