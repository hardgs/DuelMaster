-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72589042, "Goddess of Sweet Revenge", function(c)
  c:ignition{
    range = { "hand" },
    description = "While you control no cards and this is the only card in your hand, when an opponent's monster declares an attack: You can discard this card; destroy as many cards as possible your opponent controls, then you can Special Summon 1 monster from your Deck.",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
