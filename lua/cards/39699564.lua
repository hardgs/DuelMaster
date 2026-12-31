-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39699564, "Brotherhood of the Fire Fist - Leopard", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, if this card was Normal or Special Summoned this turn: You can Tribute 1 \"Fire Fist\" monster; Set 1 \"Fire Formation\" Spell/Trap Card directly from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "fire fist" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
