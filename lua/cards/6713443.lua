-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6713443, "Ultimate Fire Formation - Seito", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 7 \"Fire Formation\" Spell/Trap Cards from your Graveyard; Special Summon as many \"Fire Fist\" monsters as possible from your Graveyard, then you can Set \"Fire Formation\" Spell/Trap Cards directly from your Deck, except \"Ultimate Fire Formation - Seito\", up to the number of monsters Special Summ",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 7, filter = { names = { "fire formation" }, kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "fire fist" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
