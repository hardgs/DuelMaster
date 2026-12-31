-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78748366, "Void Vanishment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; add 1 \"Void\" Spell/Trap Card from your Deck to your hand, except \"Void Vanishment\" or \"Null and Void\", also you cannot Normal or Special Summon monsters for the rest of this turn, except \"Infernoid\" monsters. If an \"Infernoid\" monster you control battles an opponent's monster",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "void" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
