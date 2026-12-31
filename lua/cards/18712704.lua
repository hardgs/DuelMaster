-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18712704, "Infernity Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when an \"Infernity\" monster is selected as an attack target while you have no cards in your hand. Destroy the attacking monster and Special Summon 1 \"Infernity\" monster from your Graveyard.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "infernity" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
