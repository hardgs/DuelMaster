-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30562585, "ZERO-MAX", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Activate only if you have no cards in your hand. Select 1 \"Infernity\" monster in your Graveyard. Special Summon it, and destroy all face-up monsters on the field with ATK lower than the Special Summoned monster's ATK. You cannot conduct your Battle Phase during the same turn you activate this card.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
